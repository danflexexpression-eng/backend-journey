package com.example.billing.dao;

import com.example.billing.model.Product;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class JdbcProductRepository implements Repository<Product, Integer> {

    private static final String COLUMNS = "id, name, price, quantity";
    private static final String SELECT_ALL = "SELECT " + COLUMNS + " FROM products_shop ORDER BY id";
    private static final String SELECT_BY_ID = "SELECT " + COLUMNS + " FROM products_shop WHERE id = ?";
    private static final String INSERT =
            "INSERT INTO products_shop (product_code, name, price, category_id, description, quantity) "
                    + "VALUES (?, ?, ?, ?, ?, ?) RETURNING id";
    private static final String UPDATE =
            "UPDATE products_shop SET name = ?, price = ?, quantity = ? WHERE id = ?";
    private static final String DELETE = "DELETE FROM products_shop WHERE id = ?";
    private static final String DECREASE_STOCK =
            "UPDATE products_shop SET quantity = quantity - ? WHERE id = ? AND quantity >= ?";

    public Product insert(String code, String name, BigDecimal price,
                          int categoryId, String description, int quantity) {
        new Product(0, name, price, quantity);   // reuse the record's validation first
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(INSERT)) {
            ps.setString(1, code);
            ps.setString(2, name);
            ps.setBigDecimal(3, price);
            ps.setInt(4, categoryId);
            ps.setString(5, description);
            ps.setInt(6, quantity);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return new Product(rs.getInt("id"), name, price, quantity);
            }
        } catch (SQLException e) {
            if ("23505".equals(e.getSQLState())) {
                throw new IllegalArgumentException("Product code already exists: " + code, e);
            }
            if ("23503".equals(e.getSQLState())) {
                throw new IllegalArgumentException("Category does not exist: " + categoryId, e);
            }
            throw new DataAccessException("Could not insert product", e);
        }
    }

    @Override
    public void save(Product product) {
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(UPDATE)) {
            ps.setString(1, product.name());
            ps.setBigDecimal(2, product.price());
            ps.setInt(3, product.quantity());
            ps.setInt(4, product.id());
            if (ps.executeUpdate() == 0) {
                throw new IllegalArgumentException("Product not found: " + product.id());
            }
        } catch (SQLException e) {
            throw new DataAccessException("Could not save product " + product.id(), e);
        }
    }

    @Override
    public Product findById(Integer id) {
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(SELECT_BY_ID)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? map(rs) : null;
            }
        } catch (SQLException e) {
            throw new DataAccessException("Could not load product " + id, e);
        }
    }

    @Override
    public List<Product> findAll() {
        List<Product> products = new ArrayList<>();
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(SELECT_ALL);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                products.add(map(rs));
            }
            return products;
        } catch (SQLException e) {
            throw new DataAccessException("Could not load products", e);
        }
    }

    @Override
    public void deleteById(Integer id) {
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(DELETE)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            if ("23503".equals(e.getSQLState())) {
                throw new IllegalStateException(
                        "Product " + id + " is used on invoices or supplies and cannot be deleted", e);
            }
            throw new DataAccessException("Could not delete product " + id, e);
        }
    }

    public boolean decreaseStock(int productId, int amount) {
        if (amount <= 0) {
            throw new IllegalArgumentException("Amount must be positive");
        }
        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(DECREASE_STOCK)) {
            ps.setInt(1, amount);
            ps.setInt(2, productId);
            ps.setInt(3, amount);
            return ps.executeUpdate() == 1;
        } catch (SQLException e) {
            throw new DataAccessException("Could not decrease stock of product " + productId, e);
        }
    }

    private Product map(ResultSet rs) throws SQLException {
        return new Product(
                rs.getInt("id"),
                rs.getString("name"),
                rs.getBigDecimal("price"),
                rs.getInt("quantity"));
    }
}