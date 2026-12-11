package com.example.billing.dao;

import com.example.billing.model.Product;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class JdbcProductRepository {

    private static final String SELECT_ALL =
            "SELECT id, name, price, quantity FROM products_shop ORDER BY id";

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

    private Product map(ResultSet rs) throws SQLException {
        return new Product(
                rs.getInt("id"),
                rs.getString("name"),
                rs.getBigDecimal("price"),
                rs.getInt("quantity"));
    }


    public Optional<Product> findById(int id) {

        String sql = "SELECT id, name, price, quantity "
                + "FROM products_shop WHERE id = ?";

        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    Product product = new Product(
                            rs.getInt("id"),
                            rs.getString("name"),
                            rs.getBigDecimal("price"),
                            rs.getInt("quantity")
                    );

                    return Optional.of(product);
                }

                return Optional.empty();

            }

        } catch (SQLException e) {
            throw new DataAccessException("Could not find product", e);
        }
    }
}