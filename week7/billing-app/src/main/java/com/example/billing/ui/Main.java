package com.example.billing.ui;
import com.example.billing.dao.*;
import com.example.billing.model.*;
import com.example.billing.service.*;
import java.math.BigDecimal;
import java.util.*;


public class Main {
        public static void main(String[] args) {
            Product p1 = new Product(1, "Rice 50kg", new BigDecimal("85000.00"), 40);
            Product p2 = new Product(1, "Rice 50kg", new BigDecimal("85000.00"), 40);
//            Product p3 = new Product(2, "Beans 10kg", new BigDecimal("10000.00"), 15);
//            System.out.println(p3);
            System.out.println(p1);
            System.out.println(p1.equals(p2));
            System.out.println(p1 == p2);
            System.out.println(p1.name());
            Set<Product> set = new HashSet<>();
            set.add(p1);
            set.add(p2);
            System.out.println(set.size());

//            //comparing big-decimal and decimal
//            System.out.println(0.1 + 0.2);
//            System.out.println(new BigDecimal("0.1").add(new BigDecimal("0.2")));

            List<PaymentMethod> methods = List.of(new CashPayment(), new TransferPayment(), new CardPayment(), new MobileMoneyPayment());
            BigDecimal amount = new BigDecimal("10000.00");
            for (PaymentMethod m : methods) {
                System.out.println(m.label() + " fee: " + m.fee(amount));
            }
            System.out.println(" ");
            //using payment service
            PaymentService service = new PaymentService(
                    List.of(new CashPayment(), new TransferPayment(), new CardPayment(), new MobileMoneyPayment()));
            BigDecimal newAmount = new BigDecimal("10000.00");
            System.out.println("Total + (Card fee):" + service.totalToPay("card", newAmount ));
            System.out.println("Total + (Cash fee):" + service.totalToPay("cash", newAmount ));
            System.out.println("Total + (Transfer fee):" + service.totalToPay("transfer", newAmount ));
            System.out.println("Total + (mobile fee):" + service.totalToPay("mobile", newAmount ));

            List<Customer> customers = new ArrayList<>();
            customers.add(new Customer(1, "Amina", "Bello", "amina@example.com"));
            customers.add(new Customer(2, "Chidi", "Okafor", "chidi@example.com"));
            customers.add(new Customer(3, "Ngozi", "Eze", "ngozi@example.com"));
            customers.add(new Customer(1, "Amina", "Bello", "amina@example.com"));
            System.out.println(customers.size());
            for (Customer c : customers) {
                System.out.println(c);
            }

            Set<Customer> unique = new HashSet<>(customers);
            System.out.println(unique.size());

            Map<Integer, Customer> byId = new HashMap<>();
            for (Customer c : customers) {
                byId.put(c.getId(), c);
            }
            System.out.println(byId.size());
            System.out.println(byId.get(2));
//            System.out.println(byId.get(99)); //no customer with id(99)

//            List<String> names = List.of("A", "B");
//            names.add("C");//immutable list can not be added

            Repository<Customer, Integer> repo = new InMemoryCustomerRepository();
            repo.save(new Customer(1, "Amina", "Bello", "amina@example.com"));
            repo.save(new Customer(2, "Chidi", "Okafor", "chidi@example.com"));
            repo.save(new Customer(1, "Amina", "Bello-Adeyemi", "amina@example.com"));
            System.out.println(repo.findAll().size());
            System.out.println(repo.findById(1));
            System.out.println(repo.findById(99));
            repo.deleteById(2);
            System.out.println(repo.findAll().size());

            List<Customer> all = repo.findAll();
            all.clear();
            System.out.println(repo.findAll().size());

            InMemoryCustomerRepository concrete = new InMemoryCustomerRepository();
            concrete.save(new Customer(1, "Amina", "Bello", "amina@example.com"));
            concrete.save(new Customer(2, "Chidi", "Okafor", "chidi@example.com"));
            concrete.liveView().clear();
            System.out.println(concrete.findAll().size());

            Repository<Product, Integer> products = new InMemoryProductRepository();
            products.save(new Product(1, "Rice 50kg", new BigDecimal("85000.00"), 40));
            products.save(new Product(2, "Cooking Oil 5L", new BigDecimal("12500.00"), 120));
            System.out.println(products.findAll().size());
            System.out.println(products.findById(1).name());
            products.deleteById(1);
            System.out.println(products.findAll().size());
            System.out.println(products.findById(1));

        }
    }
