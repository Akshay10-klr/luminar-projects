
package com.luminar.service;

import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.luminar.entity.Customer;
import com.luminar.entity.Flower;
import com.luminar.entity.FlowerRate;
import com.luminar.entity.SaleItem;
import com.luminar.entity.SalesHead;
import com.luminar.entity.Stock;
import com.luminar.entity.StockHistory;

import com.luminar.repository.SaleItemRepository;
import com.luminar.repository.SalesHeadRepository;
import com.luminar.repository.StockRepository;
import com.luminar.repository.StockHistoryRepository;

@Service
public class SalesServiceImpl implements SalesService {

    @Autowired
    private SalesHeadRepository salesHeadRepository;

    @Autowired
    private SaleItemRepository saleItemRepository;

    @Autowired
    private CustomerService customerService;

    @Autowired
    private FlowerService flowerService;

    @Autowired
    private FlowerRateService flowerRateService;

    @Autowired
    private StockRepository stockRepository;

    @Autowired
    private StockHistoryRepository stockHistoryRepository;

    @Override
    public List<SalesHead> getAllBills() {
        return salesHeadRepository.findAll();
    }

    @Override
    public SalesHead getBillById(Integer billNo) {
        return salesHeadRepository.findById(billNo).orElse(null);
    }

    @Override
    @Transactional
    public SalesHead saveBill(
            Integer customerId,
            List<Integer> flowerIds,
            List<BigDecimal> quantities) {

        if (flowerIds == null || quantities == null ||
                flowerIds.isEmpty() || flowerIds.size() != quantities.size()) {
            throw new IllegalArgumentException("Invalid bill items");
        }

        Customer customer = customerService.getCustomerById(customerId);

        if (customer == null) {
            throw new IllegalArgumentException("Customer not found");
        }

        // Create bill header
        SalesHead salesHead = new SalesHead();

        salesHead.setCustomer(customer);
        salesHead.setBillDate(LocalDate.now());
        salesHead.setTotalAmount(BigDecimal.ZERO);

        // Save first to generate bill number
        salesHead = salesHeadRepository.save(salesHead);

        BigDecimal grandTotal = BigDecimal.ZERO;

        List<SaleItem> items = new ArrayList<>();

        for (int i = 0; i < flowerIds.size(); i++) {

            Flower flower = flowerService.getFlowerById(flowerIds.get(i));

            if (flower == null) {
                throw new IllegalArgumentException("Flower not found");
            }

            BigDecimal quantity = quantities.get(i);

            if (quantity == null || quantity.compareTo(BigDecimal.ZERO) <= 0) {
                throw new IllegalArgumentException("Invalid flower quantity");
            }

            // Find current stock
            Stock stock = stockRepository.findByFlower(flower);

            if (stock == null) {
                throw new IllegalArgumentException(
                        "Stock not available for " + flower.getFlowerName());
            }

            // Check sufficient stock
            if (stock.getQuantityAvailable().compareTo(quantity) < 0) {
                throw new IllegalArgumentException(
                        "Insufficient stock for " + flower.getFlowerName()
                        + ". Available: " + stock.getQuantityAvailable() + " grams");
            }

            // Get latest flower rate
            FlowerRate flowerRate = flowerRateService.getLatestRate(flower);

            if (flowerRate == null) {
                throw new IllegalArgumentException("Flower rate not available");
            }

            BigDecimal rate = flowerRate.getFlowerRate();

            // Calculate amount: grams * rate per kg / 1000
            BigDecimal amount = quantity.multiply(rate)
                    .divide(new BigDecimal("1000"), 2, RoundingMode.HALF_UP);

            // Create sale item
            SaleItem item = new SaleItem();

            item.setSalesHead(salesHead);
            item.setSlNo(i + 1);
            item.setFlower(flower);
            item.setQty(quantity);
            item.setRate(rate);
            item.setAmount(amount);

            items.add(item);

            grandTotal = grandTotal.add(amount);

            // Deduct sold quantity from stock
            BigDecimal remainingStock =
                    stock.getQuantityAvailable().subtract(quantity);

            stock.setQuantityAvailable(remainingStock);
            stockRepository.save(stock);

            // Record stock deduction in history
            StockHistory history = new StockHistory();

            history.setFlower(flower);
            history.setStockDate(LocalDate.now());
            history.setStockQuantity(quantity.negate());

            stockHistoryRepository.save(history);
        }

        // Save all sale items
        saleItemRepository.saveAll(items);

        // Update bill total
        salesHead.setTotalAmount(grandTotal);

        return salesHeadRepository.save(salesHead);
    }

    @Override
    public List<SalesHead> getBillsByDate(LocalDate date) {
        return salesHeadRepository.findByBillDate(date);
    }

    @Override
    public List<SalesHead> getBillsBetweenDates(
            LocalDate startDate, LocalDate endDate) {
        return salesHeadRepository.findByBillDateBetween(startDate, endDate);
    }
}
