package com.example.billing.dao;

import com.example.billing.model.Customer;

import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

public class JdbcCustomerRepository implements Repository<Customer, Integer> {

    private static final String COLUMNS = "id, customer_code, first_name, last_name, city, state, "
            + "address, phone_number, dob, email, created_at, customer_status";
    private static final String SELECT_ALL = "SELECT " + COLUMNS + " FROM customers_shop ORDER BY id";
    private static final String SELECT_BY_ID = "SELECT " + COLUMNS + " FROM customers_shop WHERE id = ?";
    private static final String INSERT = "INSERT INTO customers_shop (customer_code, first_name, last_name, city, state, "
                    + "address, phone_number, dob, email, customer_status) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?) RETURNING id, created_at";
    private static final String UPDATE =
            "UPDATE customers_shop SET customer_code = ?, first_name = ?, last_name = ?, "
                    + "city = ?, state = ?, address = ?, phone_number = ?, dob = ?, "
                    + "email = ?, customer_status = ? WHERE id = ?";
    private static final String DELETE = "DELETE FROM customers_shop WHERE id = ?";

    public Customer insert(String customerCode, String firstName, String lastName,
                           String city, String state, String address, String phoneNumber,
                           LocalDate dob, String email, String customerStatus) {
        Customer customer = new Customer(
                0, customerCode, firstName, lastName,
                city, state, address, phoneNumber, dob,
                email, null, customerStatus );   // reuse the record's validation first
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(INSERT)) {
            ps.setString(1, customer.getCustomerCode());
            ps.setString(2, customer.getFirstName());
            ps.setString(3, customer.getLastName());
            ps.setString(4, customer.getCity());
            ps.setString(5, customer.getState());
            ps.setString(6, customer.getAddress());
            ps.setString(7, customer.getPhoneNumber());
            ps.setObject(8, customer.getDob(), Types.DATE);
            ps.setString(9, customer.getEmail());
            ps.setString(10, customer.getCustomerStatus());
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) {
                    throw new DataAccessException("Customer was not created.", null);
                }
                return new Customer(
                        rs.getInt("id"),
                        customer.getCustomerCode(),
                        customer.getFirstName(),
                        customer.getLastName(),
                        customer.getCity(),
                        customer.getState(),
                        customer.getAddress(),
                        customer.getPhoneNumber(),
                        customer.getDob(),
                        customer.getEmail(),
                        rs.getTimestamp("created_at").toLocalDateTime(),
                        customer.getCustomerStatus());
            }
        } catch (SQLException e) {
            if ("23505".equals(e.getSQLState())) {
                throw new IllegalArgumentException(
                        "Customer already exists. Please check the customer code, email, or phone number.", e);
            }
            throw new DataAccessException("Could not insert Customer", e);
        }
    }

    @Override
    public void save(Customer customer) {
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(UPDATE)) {
            ps.setString(1, customer.getCustomerCode());
            ps.setString(2, customer.getFirstName());
            ps.setString(3, customer.getLastName());
            ps.setString(4, customer.getCity());
            ps.setString(5, customer.getState());
            ps.setString(6, customer.getAddress());
            ps.setString(7, customer.getPhoneNumber());
            ps.setObject(8, customer.getDob(), Types.DATE);
            ps.setString(9, customer.getEmail());
            ps.setString(10, customer.getCustomerStatus());
            ps.setInt(11, customer.getId());
            if (ps.executeUpdate() == 0) {
                throw new IllegalArgumentException("Customer not found: " + customer.getId());
            }
        } catch (SQLException e) {
            if ("23505".equals(e.getSQLState())) {
                throw new IllegalArgumentException(
                        "Customer already exists. Please check the customer code, email, or phone number.", e);
            }
            throw new DataAccessException("Could not save customer " + customer.getId(), e);
        }
    }

    @Override
    public Customer findById(Integer id) {
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(SELECT_BY_ID)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? map(rs) : null;
            }
        } catch (SQLException e) {
            throw new DataAccessException("Could not load customer " + id, e);
        }
    }

    @Override
    public List<Customer> findAll() {
        List<Customer> customer = new ArrayList<>();
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(SELECT_ALL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                customer.add(map(rs));
            }
            return customer;
        } catch (SQLException e) {
            throw new DataAccessException("Could not load customers", e);
        }
    }

    @Override
    public void deleteById(Integer id) {
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(DELETE)) {
            ps.setInt(1, id);
            if (ps.executeUpdate() == 0) {
                throw new IllegalArgumentException("Customer not found: " + id);
            }
        } catch (SQLException e) {
            if ("23503".equals(e.getSQLState())) {
                throw new IllegalStateException(
                        "Customer " + id + " is in use and cannot be deleted", e);
            }
            throw new DataAccessException("Could not delete customer " + id, e);
        }
    }

    private Customer map(ResultSet rs) throws SQLException {
        Date dob = rs.getDate("dob");
        Timestamp createdAt = rs.getTimestamp("created_at");
        return new Customer(
                rs.getInt("id"),
                rs.getString("customer_code"),
                rs.getString("first_name"),
                rs.getString("last_name"),
                rs.getString("city"),
                rs.getString("state"),
                rs.getString("address"),
                rs.getString("phone_number"),
                dob == null ? null : dob.toLocalDate(),
                rs.getString("email"),
                createdAt == null ? null : createdAt.toLocalDateTime(),
                rs.getString("customer_status"));
    }

}