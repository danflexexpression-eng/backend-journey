package com.example.billing.ui;
import com.example.billing.dao.*;
import com.example.billing.model.*;
import com.example.billing.service.*;
import java.math.BigDecimal;
import java.sql.*;
import java.time.LocalDate;
import java.util.*;
import java.util.stream.Collectors;
import java.util.UUID;

public class Main {
        public static void main(String[] args){
//            List<Product> items = List.of(
//                    new Product(1, "Rice 50kg", new BigDecimal("85000.00"), 40),
//                    new Product(2, "Cooking Oil 5L", new BigDecimal("12500.00"), 120),
//                    new Product(3, "Laptop Bag", new BigDecimal("15000.00"), 25),
//                    new Product(4, "USB Flash Drive 64GB", new BigDecimal("6500.00"), 200),
//                    new Product(5, "Office Chair", new BigDecimal("45000.00"), 15));
//
//            Predicate<Product> expensive = p -> p.price().compareTo(new BigDecimal("20000")) > 0;
//            System.out.println(expensive.test(items.get(0)));
//            System.out.println(expensive.test(items.get(3)));
//
//            Discount tenPercent = price -> price.multiply(new BigDecimal("0.90"));
//            System.out.println("Discount: " + tenPercent.apply(new BigDecimal("1000.00")));
//
//            List<String> names = items.stream()
//                    .filter(p -> p.price().compareTo(new BigDecimal("20000")) > 0)
//                    .map(Product::name)
//                    .toList();
//            System.out.println("names: " + names);
//            System.out.println(items.size());
//
//            items.stream()
//                    .sorted(Comparator.comparing(Product::price).reversed())
//                    .map(Product::name)
//                    .forEach(System.out::println);
//
//            BigDecimal stockValue = items.stream()
//                    .map(p -> p.price().multiply(BigDecimal.valueOf(p.quantity())))
//                    .reduce(BigDecimal.ZERO, BigDecimal::add);
//            System.out.println(stockValue);
//
//            System.out.println(items.stream().filter(p -> p.quantity() > 100).count());
//            Optional<Product> found = items.stream().filter(p -> p.id() == 99).findFirst();
//            System.out.println(found.isPresent());
//            System.out.println(found.map(Product::name).orElse("none"));
//
//            Product p1 = new Product(1, "Rice 50kg", new BigDecimal("85000.00"), 40);
//            Product p2 = new Product(1, "Rice 50kg", new BigDecimal("85000.00"), 40);
////            Product p3 = new Product(2, "Beans 10kg", new BigDecimal("10000.00"), 15);
////            System.out.println(p3);
//            System.out.println(p1);
//            System.out.println(p1.equals(p2));
//            System.out.println(p1 == p2);
//            System.out.println(p1.name());
//            Set<Product> set = new HashSet<>();
//            set.add(p1);
//            set.add(p2);
//            System.out.println(set.size());
//
////            //comparing big-decimal and decimal
////            System.out.println(0.1 + 0.2);
////            System.out.println(new BigDecimal("0.1").add(new BigDecimal("0.2")));
//
//            List<PaymentMethod> methods = List.of(new CashPayment(), new TransferPayment(), new CardPayment(), new MobileMoneyPayment());
//            BigDecimal amount = new BigDecimal("10000.00");
//            for (PaymentMethod m : methods) {
//                System.out.println(m.label() + " fee: " + m.fee(amount));
//            }
//            System.out.println(" ");
//            //using payment service
//            PaymentService service = new PaymentService(
//                    List.of(new CashPayment(), new TransferPayment(), new CardPayment(), new MobileMoneyPayment()));
//            BigDecimal newAmount = new BigDecimal("10000.00");
//            System.out.println("Total + (Card fee):" + service.totalToPay("card", newAmount ));
//            System.out.println("Total + (Cash fee):" + service.totalToPay("cash", newAmount ));
//            System.out.println("Total + (Transfer fee):" + service.totalToPay("transfer", newAmount ));
//            System.out.println("Total + (mobile fee):" + service.totalToPay("mobile", newAmount ));
//
//            List<Customer> customers = new ArrayList<>();
//            customers.add(new Customer(1, "Amina", "Bello", "amina@example.com"));
//            customers.add(new Customer(2, "Chidi", "Okafor", "chidi@example.com"));
//            customers.add(new Customer(3, "Ngozi", "Eze", "ngozi@example.com"));
//            customers.add(new Customer(1, "Amina", "Bello", "amina@example.com"));
//            System.out.println(customers.size());
//            for (Customer c : customers) {
//                System.out.println(c);
//            }
//
//            Set<Customer> unique = new HashSet<>(customers);
//            System.out.println(unique.size());
//
//            Map<Integer, Customer> byId = new HashMap<>();
//            for (Customer c : customers) {
//                byId.put(c.getId(), c);
//            }
//            System.out.println(byId.size());
//            System.out.println(byId.get(2));
////            System.out.println(byId.get(99)); //no customer with id(99)
//
////            List<String> names = List.of("A", "B");
////            names.add("C");//immutable list can not be added
//
//            Repository<Customer, Integer> repo = new InMemoryCustomerRepository();
//            repo.save(new Customer(1, "Amina", "Bello", "amina@example.com"));
//            repo.save(new Customer(2, "Chidi", "Okafor", "chidi@example.com"));
//            repo.save(new Customer(1, "Amina", "Bello-Adeyemi", "amina@example.com"));
//            System.out.println(repo.findAll().size());
//            System.out.println(repo.findById(1));
//            System.out.println(repo.findById(99));
//            repo.deleteById(2);
//            System.out.println(repo.findAll().size());
//
//            List<Customer> all = repo.findAll();
//            all.clear();
//            System.out.println(repo.findAll().size());
//
//            InMemoryCustomerRepository concrete = new InMemoryCustomerRepository();
//            concrete.save(new Customer(1, "Amina", "Bello", "amina@example.com"));
//            concrete.save(new Customer(2, "Chidi", "Okafor", "chidi@example.com"));
//            concrete.liveView().clear();
//            System.out.println(concrete.findAll().size());
//
//            Repository<Product, Integer> products = new InMemoryProductRepository();
//            products.save(new Product(1, "Rice 50kg", new BigDecimal("85000.00"), 40));
//            products.save(new Product(2, "Cooking Oil 5L", new BigDecimal("12500.00"), 120));
//            System.out.println(products.findAll().size());
//            System.out.println(products.findById(1).name());
//            products.deleteById(1);
//            System.out.println(products.findAll().size());
//            System.out.println(products.findById(1));
//            //exception preeminence
//            try {
//                System.out.println("opening");
//                double x = 10;
//                double y = 0;
//                double z = x/y;
//                System.out.println("never printed");
//            } catch (ArithmeticException e) {
//                System.out.println("caught");
//            } finally {
//                System.out.println("always runs");
//            }
//
//            ProductService productService = new ProductService(products);
//            System.out.println(productService.getProduct(2).name());
//            try {
//                productService.getProduct(99);
//            } catch (ProductNotFoundException e) {
//                System.out.println("Handled: " + e.getMessage());
//            }
//
//            try {
//                Files.readAllLines(Path.of("missing.txt"));
//            } catch (java.io.IOException e) {
//                System.out.println("Could not read file: " + e.getMessage());
//            }
//
//            try (FakeConnection c = new FakeConnection()) {
//                c.query(false);
//            }
//            try (FakeConnection c = new FakeConnection()) {
//                c.query(true);
//            } catch (IllegalStateException e) {
//                System.out.println("handled: " + e.getMessage());
//            }
//
//            System.out.println("for grouping and total");
//
//            List<InvoiceLine> lines = Arrays.asList(
//                    new InvoiceLine("INV-0001", "Rice 50kg", 1, new BigDecimal("85000.00")),
//                    new InvoiceLine("INV-0001", "Cooking Oil 5L", 2, new BigDecimal("12500.00")),
//                    new InvoiceLine("INV-0002", "Laptop Bag", 1, new BigDecimal("15000.00")),
//                    new InvoiceLine("INV-0002", "Office Chair", 1, new BigDecimal("45000.00")),
//                    new InvoiceLine("INV-0003", "USB Flash Drive 64GB", 3, new BigDecimal("6500.00")));
//
//            Map<String, BigDecimal> totals = lines.stream().collect(Collectors.groupingBy(
//                    InvoiceLine::invoiceNo,
//                    TreeMap::new,
//                    Collectors.reducing(BigDecimal.ZERO, InvoiceLine::lineTotal, BigDecimal::add)));
//            System.out.println(totals);
//
//            Map<String, Long> counts = lines.stream().collect(Collectors.groupingBy(
//                    InvoiceLine::invoiceNo, TreeMap::new, Collectors.counting()));
//            System.out.println(counts);
//
//            BigDecimal grand = totals.values().stream().reduce(BigDecimal.ZERO, BigDecimal::add);
//            System.out.println(grand);
//
//            //total above 50000
//            Map<String, BigDecimal> totalsAbove50000 = lines.stream().collect(Collectors.groupingBy(
//                    InvoiceLine::invoiceNo,
//                    TreeMap::new,
//                    Collectors.reducing(BigDecimal.ZERO, InvoiceLine::lineTotal, BigDecimal::add)));
//
//            totalsAbove50000.entrySet().removeIf(entry ->
//                    entry.getValue().compareTo(new BigDecimal("50000")) <= 0);
//
//            System.out.println("totalAbove50000: " + totalsAbove50000);

//            miniTest();
//
//            dbTest();
//
//            schemaTest();
//
//            getCustomers();
//
//            getProducts();
//
//            repoTest();

//            findByIdTest();

//            findCustomerSafe("ngozi@example.com");
//            findCustomerSafe("nobody@example.com");
//            findCustomerSafe("x' OR '1'='1");
//            findCustomerSafe("it's");

//                categoryTest();

//            productRepoTest();

//            customerTestRepo();
            customerRepoTest();


        }

    static void miniTest(){
        InMemoryProductRepository repo = new InMemoryProductRepository();
        repo.save(new Product(1, "Rice 50kg", new BigDecimal("85000.00"), 40));
        repo.save(new Product(2, "Cooking Oil", new BigDecimal("12500.00"), 120));
        repo.save(new Product(3, "Laptop Bag", new BigDecimal("15000.00"), 25));
        repo.save(new Product(4, "USB Flash Drive 65GB", new BigDecimal("6500.00"), 200));
        repo.save(new Product(5, "Office Chair", new BigDecimal("45000.00"), 15));

        StockService stock = new StockService(repo);
        stock.remove(1, 10);
        System.out.println(repo.findById(1).quantity());
        try {
            stock.remove(1, 50);
        } catch (InsufficientStockException inse) {
            System.out.println(inse.getMessage());
        }

        try {
            stock.remove(99, 1);
        } catch (ProductNotFoundException pnfe) {
            System.out.println(pnfe.getMessage());
        }

        try {
            stock.remove(2, 0);
        } catch (IllegalArgumentException iae) {
            System.out.println(iae.getMessage());
        }
        //check for product quantity > 30 and join their names
        String highProducts = repo.findAll().stream()
                .filter(p -> p.quantity() > 30)
                .sorted(Comparator.comparingInt(Product::quantity))
                .map(Product::name)
                .collect(Collectors.joining(", "));
        System.out.println(highProducts);

        //check for product quantity < 10 and join their names (added task)
        String lowProduct = repo.findAll().stream()
                .filter(p -> p.quantity() < 10)
                .sorted(Comparator.comparingInt(Product::quantity))
                .map(Product::name)
                .collect(Collectors.joining(", "));
        System.out.println(lowProduct);

        //check total stock values(price*quantity and then sum all)
        BigDecimal totalStockValue = repo.findAll().stream()
                .map(p -> p.price().multiply(BigDecimal.valueOf(p.quantity())))
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        System.out.println("Total stock value: " + totalStockValue);

        //cheapest product (added task)
        String productCheap = repo.findAll().stream()
                .min(Comparator.comparing(Product::price))
                .map(Product::name)
                .orElse("none");
        System.out.println(productCheap);

        //most costly product (added exercise)
        String productCost = repo.findAll().stream()
                .max(Comparator.comparing(Product::price))
                .map(Product::name)
                .orElse("none");
        System.out.println(productCost);

        //highest stock(added exercise)
        String productStockHigh = repo.findAll().stream()
                .max(Comparator.comparing(Product::quantity))
                .map(Product::name)
                .orElse("none");
        System.out.println(productStockHigh);

        //total number of product(added task)
        long productTotal = repo.findAll().size();
        System.out.println("Total number of products: " + productTotal);

        //total stock quantity(added task)
        int totalQuantity = repo.findAll().stream()
                .mapToInt(Product::quantity)
                .sum();
        System.out.println("Total stock quantity: " + totalQuantity);
    }

    private static void dbTest() {
        try (Connection c = Db.connect()) {
            System.out.println("Connected: " + !c.isClosed());
            System.out.println(c.getMetaData().getDatabaseProductName()
                    + " " + c.getMetaData().getDatabaseProductVersion());
        } catch (SQLException e) {
            System.out.println("DB error: " + e.getMessage()
                    + " (state " + e.getSQLState() + ")");
        }
    }

    static void schemaTest() {
        String sql = "SELECT COUNT(*) FROM customers_shop";

        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            rs.next();
            System.out.println("customers: " + rs.getInt(1));

        } catch (SQLException e) {
            System.out.println("DB error: " + e.getMessage()
                    + " (state " + e.getSQLState() + ")");
        }
    }

    static void getCustomers() {
        String sql = "SELECT id, customer_code, first_name, last_name, email, phone_number ,city "
                + "FROM customers_shop";

        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                int id = rs.getInt("id");
                String code = rs.getString("customer_code");
                String firstName = rs.getString("first_name");
                String lastName = rs.getString("last_name");
                String email = rs.getString("email");
                String phone_number = rs.getString("phone_number");
                String city = rs.getString("city");

                System.out.println("ID: " + id);
                System.out.println("Code: " + code);
                System.out.println("Name: " + firstName + " " + lastName);
                System.out.println("Email: " + email);
                System.out.println("City: " + city);
                System.out.println("PhoneNumber: " + (phone_number == null ? "no phone number" : phone_number));
                System.out.println("-------------------------");
            }

        } catch (SQLException e) {
            System.out.println("DB error: " + e.getMessage()
                    + " (state " + e.getSQLState() + ")");
        }
    }

    static void getProducts() {
        String sql = "SELECT id, product_code, name, price, category_id, description, quantity "
                + "FROM products_shop ORDER BY id";

        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                int id = rs.getInt("id");
                String code = rs.getString("product_code");
                String name = rs.getString("name");
                BigDecimal price = rs.getBigDecimal("price");
                int categoryId = rs.getInt("category_id");
                String description = rs.getString("description");
                int quantity = rs.getInt("quantity");

                System.out.println("ID: " + id);
                System.out.println("Code: " + code);
                System.out.println("Name: " + name);
                System.out.println("Price: " + price);
                System.out.println("Category: " + categoryId);
                System.out.println("Description: " + (description == null ? "none" : description));
                System.out.println("Quantity: " + quantity);
                System.out.println("-------------------------");
            }
        } catch (SQLException e) {
            System.out.println("DB error: " + e.getMessage()
                    + " (state " + e.getSQLState() + ")");
        }
    }

    static void repoTest() {
        JdbcProductRepository repo = new JdbcProductRepository();
        List<Product> all = repo.findAll();
        System.out.println(all.size());
        all.forEach(System.out::println);
        BigDecimal value = all.stream()
                .map(p -> p.price().multiply(BigDecimal.valueOf(p.quantity())))
                .reduce(BigDecimal.ZERO, BigDecimal::add);
        System.out.println("Total stock cost: "+value);
    }

    static void findByIdTest() {

        JdbcProductRepository repo = new JdbcProductRepository();

        Optional<Product> product = Optional.ofNullable(repo.findById(2));

        product.ifPresentOrElse(
                System.out::println,
                () -> System.out.println("Product not found")
        );
    }

    //safe practise
    static void findCustomerSafe(String email) {
        String sql = "SELECT id, first_name, last_name, email FROM customers_shop WHERE email = ?";
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                int n = 0;
                while (rs.next()) {
                    n++;
                    System.out.println(rs.getInt("id") + " | " + rs.getString("first_name")
                            + " " + rs.getString("last_name") + " | " + rs.getString("email"));
                }
                System.out.println("rows: " + n);
            }
        } catch (SQLException e) {
            System.out.println("DB error: " + e.getMessage() + " (state " + e.getSQLState() + ")");
        }
    }

    static void categoryTest() {

        JdbcCategoryRepository repo = new JdbcCategoryRepository();

        // Generate a unique name for every test run
        String testName = "Pump_" + UUID.randomUUID().toString().substring(0, 8);

        Category created = null;

        try {

            // INSERT CATEGORY
            created = repo.insert(testName);

            System.out.println("Created: " + created);


            // TEST DUPLICATE CATEGORY
            try {
                repo.insert(testName);

            } catch (DataAccessException e) {
                System.out.println("Duplicate test: " + e.getMessage());
            }


            // RENAME CATEGORY
            String newName = "Masonry_" + UUID.randomUUID().toString().substring(0, 8);

            System.out.println("Rename successful: "
                    + repo.rename(created.id(), newName));


            // FIND CATEGORY BY ID
            System.out.println("Find by ID: "
                    + repo.findById(created.id()));


            // FIND ALL CATEGORIES
            System.out.println("Total categories: "
                    + repo.findAll().size());


            // DELETE CATEGORY
            System.out.println("First delete: "
                    + repo.deleteById(created.id()));


            // TRY DELETING SAME CATEGORY AGAIN
            System.out.println("Second delete: "
                    + repo.deleteById(created.id()));


            // CONFIRM CATEGORY NO LONGER EXISTS
            System.out.println("After deletion: "
                    + repo.findById(created.id())
                    .map(Category::name)
                    .orElse("none"));

        } finally {

            // CLEAN UP IF THE TEST FAILS BEFORE DELETION
            if (created != null) {

                try {
                    repo.deleteById(created.id());

                } catch (DataAccessException e) {
                    System.out.println("Test cleanup failed: "
                            + e.getMessage());
                }
            }
        }
    }

    static void productRepoTest() {
        JdbcProductRepository repo = new JdbcProductRepository();
        Product p = repo.insert("T001", "Test Item", new BigDecimal("1000.00"), 1, null, 10);
        System.out.println(p);

        StockService stock = new StockService(repo);
        stock.remove(p.id(), 3);
        System.out.println(repo.findById(p.id()).quantity());
        try {
            stock.remove(p.id(), 50);
        } catch (InsufficientStockException e) {
            System.out.println(e.getMessage());
        }

        System.out.println(repo.decreaseStock(p.id(), 5));
        System.out.println(repo.decreaseStock(p.id(), 5));
        System.out.println(repo.findById(p.id()).quantity());

        try {
            repo.insert("T001", "Duplicate", new BigDecimal("10.00"), 1, null, 1);
        } catch (IllegalArgumentException e) {
            System.out.println(e.getMessage());
        }
        try {
            repo.insert("T002", "Bad Category", new BigDecimal("10.00"), 999, null, 1);
        } catch (IllegalArgumentException e) {
            System.out.println(e.getMessage());
        }

        repo.deleteById(p.id());
        System.out.println(repo.findById(p.id()));
        try {
            repo.deleteById(1);
        } catch (IllegalStateException e) {
            System.out.println(e.getMessage());
        }
        System.out.println(repo.findAll().size());
    }

    static void customerRepoTest() {

        JdbcCustomerRepository repo = new JdbcCustomerRepository();
        Customer created = null;
        Customer created2 = null;

        try {

            // CREATE CUSTOMER
            try {
                created = repo.insert(
                        "CUS126",
                        "Daniel",
                        "Okeke",
                        "Ibadan",
                        "Oyo",
                        "12 Challenge Road",
                        "+2348025567691",
                        LocalDate.of(2009, 5, 12),
                        "danielexample14@gmail.com",
                        "inactive"
                );

                System.out.println("Customer created successfully:");
                System.out.println(created);

            } catch (IllegalArgumentException e) {
                System.out.println("Customer creation failed: " + e.getMessage());

            } catch (DataAccessException e) {
                System.out.println("Database error: " + e.getMessage());
            }

            // ONLY CONTINUE IF CUSTOMER WAS CREATED
            if (created != null) {

                // DUPLICATE CUSTOMER TEST
                System.out.println("\nDUPLICATE CUSTOMER TEST:");

                try {
                    created2 = repo.insert(
                            "CUS123",                  // Same customer code
                            "Daniel",
                            "Okeke",
                            "Ibadan",
                            "Oyo",
                            "12 Challenge Road",
                            "+2348025567682",          // Different phone
                            LocalDate.of(2009, 5, 12),
                            "danielexample12@gmail.com",    // Different email
                            "active"
                    );

                    System.out.println("Second customer created:");
                    System.out.println(created2);

                } catch (IllegalArgumentException e) {
                    System.out.println("Duplicate rejected: " + e.getMessage());

                } catch (DataAccessException e) {
                    System.out.println("Database error: " + e.getMessage());
                }

                // FIND CUSTOMER BY ID
                Customer find = repo.findById(created.getId());
                System.out.println("\nFind by ID: " + find);

                // FIND ALL CUSTOMERS
                List<Customer> customers = repo.findAll();
                System.out.println("\nTotal customers: " + customers);
                System.out.println("\nTotal customers: " + customers.size());

//                // UPDATE CUSTOMER TESTS
//                System.out.println("\nUPDATE CUSTOMER TESTS:");
//
//                // TEST 1: DUPLICATE PHONE NUMBER
//                try {
//                    Customer duplicatePhone = new Customer(
//                            created.getId(),
//                            created.getCustomerCode(),
//                            created.getFirstName(),
//                            created.getLastName(),
//                            created.getCity(),
//                            created.getState(),
//                            created.getAddress(),
//                            "08023456789", // Existing phone number (CUS1)
//                            created.getDob(),
//                            "daniel.updated@gmail.com",
//                            created.getCreatedAt(),
//                            created.getCustomerStatus()
//                    );
//
//                    repo.save(duplicatePhone);
//
//                    System.out.println("Phone update successful.");
//
//                } catch (IllegalArgumentException e) {
//                    System.out.println("Phone update rejected: " + e.getMessage());
//                }
//
//
//                // TEST 2: DUPLICATE EMAIL
//                try {
//                    Customer duplicateEmail = new Customer(
//                            created.getId(),
//                            created.getCustomerCode(),
//                            created.getFirstName(),
//                            created.getLastName(),
//                            created.getCity(),
//                            created.getState(),
//                            created.getAddress(),
//                            "+2348025567682",
//                            created.getDob(),
//                            "amina@example.com", // Existing email (CUS1)
//                            created.getCreatedAt(),
//                            created.getCustomerStatus()
//                    );
//
//                    repo.save(duplicateEmail);
//
//                    System.out.println("Email update successful.");
//
//                } catch (IllegalArgumentException e) {
//                    System.out.println("Email update rejected: " + e.getMessage());
//                }
//
//
//                // TEST 3: VALID UPDATE
//                Customer updated = new Customer(
//                        created.getId(),
//                        created.getCustomerCode(),
//                        created.getFirstName(),
//                        created.getLastName(),
//                        "Lagos",
//                        "Lagos",
//                        created.getAddress(),
//                        "+2348025567682",
//                        created.getDob(),
//                        "daniel.updated@gmail.com",
//                        created.getCreatedAt(),
//                        created.getCustomerStatus()
//                );
//
//                repo.save(updated);
//
//                created = repo.findById(created.getId());
//
//                System.out.println("\nCustomer updated successfully:");
//                System.out.println(created);

                // DELETE FIRST CUSTOMER
                repo.deleteById(created.getId());
                System.out.println("\nFirst customer deleted successfully.");

                // DELETE SECOND CUSTOMER IF CREATED
                if (created2 != null) {
                    repo.deleteById(created2.getId());
                    System.out.println("Second customer deleted successfully.");
                }

                // CONFIRM DELETION
                System.out.println("\nCONFIRM DELETION:");

                System.out.println("First customer: "
                        + Objects.toString(repo.findById(created.getId()), "None"));

                if (created2 != null) {
                    System.out.println("Second customer: "
                            + Objects.toString(repo.findById(created2.getId()), "None"));
                }
                created = null;
                created2 = null;
            }
        } finally {

            // CLEAN UP FIRST CUSTOMER
            if (created != null) {
                try {
                    repo.deleteById(created.getId());
                } catch (DataAccessException e) {
                    System.out.println("First customer cleanup failed: " + e.getMessage());
                }
            }
            // CLEAN UP SECOND CUSTOMER IF CREATED
            if (created2 != null) {
                try {
                    repo.deleteById(created2.getId());
                } catch (DataAccessException e) {
                    System.out.println("Second customer cleanup failed: " + e.getMessage());
                }
            }
        }
    }
    }
