package com.example.billing.dao;

import com.example.billing.model.Customer;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Types;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

public class JdbcCustomerRepository implements Repository<Customer, Integer> {

    private static final String COLUMNS =
            "id, customer_code, first_name, last_name, city, state, "
                    + "address, phone_number, dob, email, created_at, customer_status";

    private static final String SELECT_ALL =
            "SELECT " + COLUMNS + " FROM customers_shop ORDER BY id";

    private static final String SELECT_BY_ID =
            "SELECT " + COLUMNS + " FROM customers_shop WHERE id = ?";

    private static final String INSERT =
            "INSERT INTO customers_shop (customer_code, first_name, last_name, city, state, "
                    + "address, phone_number, dob, email, customer_status) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?) RETURNING " + COLUMNS;

    private static final String UPDATE =
            "UPDATE customers_shop SET first_name = ?, last_name = ?, city = ?, state = ?, "
                    + "address = ?, phone_number = ?, dob = ?, email = ?, customer_status = ? WHERE id = ?";

    private static final String DELETE = "DELETE FROM customers_shop WHERE id = ?";

    public Customer insert(String code, String firstName, String lastName, String city,
                           String state, String address, String phone, LocalDate dob,
                           String email, String status) {
        Customer draft = new Customer(0, code, firstName, lastName, city, state,
                address, phone, dob, email, null, status);
        check(draft);
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(INSERT)) {
            ps.setString(1, draft.getCustomerCode());
            bindDetails(ps, draft, 1);
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    throw new DataAccessException(
                            "Customer creation returned no database record.",
                            new SQLException("INSERT returned no rows.")
                    );
                }
                return map(rs);
            }
        } catch (SQLException e) {
            throw translate("insert customer", e);
        }
    }

    @Override
    public void save(Customer customer) {
        Objects.requireNonNull(customer, "customer is required");
        check(customer);
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(UPDATE)) {
            bindDetails(ps, customer, 0);
            ps.setInt(10, customer.getId());
            if (ps.executeUpdate() == 0) {
                throw new IllegalArgumentException("Customer not found: " + customer.getId());
            }
        } catch (SQLException e) {
            throw translate("save customer " + customer.getId(), e);
        }
    }

    @Override
    public Customer findById(Integer id) {
        Objects.requireNonNull(id, "id is required");
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(SELECT_BY_ID)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? map(rs) : null;
            }
        } catch (SQLException e) {
            throw translate("load customer " + id, e);
        }
    }

    @Override
    public List<Customer> findAll() {
        List<Customer> customers = new ArrayList<>();
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(SELECT_ALL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                customers.add(map(rs));
            }
            return customers;
        } catch (SQLException e) {
            throw translate("load customers", e);
        }
    }

    @Override
    public void deleteById(Integer id) {
        Objects.requireNonNull(id, "id is required");
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(DELETE)) {
            ps.setInt(1, id);
            ps.executeUpdate();            // a missing id changes 0 rows and is not an error
        } catch (SQLException e) {
            throw translate("delete customer " + id, e);
        }
    }

    // Binds the nine columns shared by INSERT and UPDATE. offset is the number of
    // parameters already bound before them (1 for INSERT, which binds the code first).
    private void bindDetails(PreparedStatement ps, Customer c, int offset) throws SQLException {
        ps.setString(offset + 1, c.getFirstName());
        ps.setString(offset + 2, c.getLastName());
        ps.setString(offset + 3, c.getCity());
        ps.setString(offset + 4, c.getState());
        ps.setString(offset + 5, c.getAddress());
        ps.setString(offset + 6, emptyToNull(c.getPhoneNumber()));
        ps.setObject(offset + 7, c.getDob(), Types.DATE);
        ps.setString(offset + 8, c.getEmail());
        ps.setString(offset + 9, c.getCustomerStatus());
    }

    private Customer map(ResultSet rs) throws SQLException {
        return new Customer(
                rs.getInt("id"),
                rs.getString("customer_code"),
                rs.getString("first_name"),
                rs.getString("last_name"),
                rs.getString("city"),
                rs.getString("state"),
                rs.getString("address"),
                rs.getString("phone_number"),
                rs.getObject("dob", LocalDate.class),
                rs.getString("email"),
                rs.getObject("created_at", LocalDateTime.class),
                rs.getString("customer_status"));
    }

    private void check(Customer c) {
        require(c.getCustomerCode(), "Customer code");
        require(c.getFirstName(), "First name");
        require(c.getLastName(), "Last name");
        require(c.getCity(), "City");
        require(c.getState(), "State");
        require(c.getAddress(), "Address");
        require(c.getEmail(), "Email");
        // phone and status are optional in the table, so they are optional here
    }

    private static void require(String value, String field) {
        if (value == null || value.isBlank()) {
            throw new IllegalArgumentException(field + " is required");
        }
    }

    private static String emptyToNull(String s) {
        return (s == null || s.isBlank()) ? null : s;
    }

    // One place turns SQL states into clear Java exceptions
    private RuntimeException translate(String action, SQLException e) {
        String state = e.getSQLState();
        String detail = e.getMessage() == null
                ? ""
                : e.getMessage().lines().findFirst().orElse("");
        // Handle duplicate values
        if ("23505".equals(state)) {
            String constraint = null;
            if (e instanceof org.postgresql.util.PSQLException pg
                    && pg.getServerErrorMessage() != null) {
                constraint = pg.getServerErrorMessage().getConstraint();
            }
            if ("customers_shop_customer_code_key".equals(constraint)) {
                return new IllegalArgumentException(
                        "Customer code already exists. Please use a different customer code.", e);
            }
            if ("customers_shop_phone_number_key".equals(constraint)) {
                return new IllegalArgumentException(
                        "Phone number already exists. Please use a different phone number.", e);
            }
            if ("customers_shop_email_key".equals(constraint)) {
                return new IllegalArgumentException(
                        "Email address already exists. Please use a different email address.", e);
            }
            return new IllegalArgumentException(
                    "Customer already exists. Please check the supplied details.", e);
        }
        // Handle foreign-key violations
        if ("23503".equals(state)) {

            if (action.startsWith("delete")) {
                return new IllegalStateException(
                        "Customer is in use and cannot be deleted.", e);
            }
            return new IllegalArgumentException(
                    "Invalid reference to another database record.", e);
        }
        // Handle other constraint and data errors
        if ("23502".equals(state)
                || "23514".equals(state)
                || "22001".equals(state)) {
            return new IllegalArgumentException("Invalid value: " + detail, e);
        }
        return new DataAccessException("Could not " + action, e);
    }
}