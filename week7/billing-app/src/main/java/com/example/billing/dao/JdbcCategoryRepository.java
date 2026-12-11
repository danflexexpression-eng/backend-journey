package com.example.billing.dao;

import com.example.billing.model.Category;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;

public class JdbcCategoryRepository {

    private static final String INSERT =
            "INSERT INTO product_categories (name) VALUES (?) RETURNING id";

    private static final String SELECT_BY_ID =
            "SELECT id, name FROM product_categories WHERE id = ?";

    private static final String SELECT_ALL =
            "SELECT id, name FROM product_categories ORDER BY id";

    private static final String RENAME =
            "UPDATE product_categories SET name = ? WHERE id = ?";

    private static final String DELETE =
            "DELETE FROM product_categories WHERE id = ?";


    // INSERT CATEGORY
    public Category insert(String name) {

        String validName = validateName(name);

        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(INSERT)) {

            ps.setString(1, validName);

            try (ResultSet rs = ps.executeQuery()) {

                if (!rs.next()) {
                    throw new SQLException("Insert returned no generated ID");
                }

                return new Category(
                        rs.getInt("id"),
                        validName
                );
            }

        } catch (SQLException e) {
            throw databaseError("Could not insert category", e);
        }
    }


    // FIND CATEGORY BY ID
    public Optional<Category> findById(int id) {

        validateId(id);

        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(SELECT_BY_ID)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {

                return rs.next()
                        ? Optional.of(map(rs))
                        : Optional.empty();
            }

        } catch (SQLException e) {
            throw databaseError("Could not load category " + id, e);
        }
    }


    // FIND ALL CATEGORIES
    public List<Category> findAll() {

        List<Category> categories = new ArrayList<>();

        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(SELECT_ALL);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                categories.add(map(rs));
            }

            return List.copyOf(categories);

        } catch (SQLException e) {
            throw databaseError("Could not load categories", e);
        }
    }


    // RENAME CATEGORY
    public boolean rename(int id, String newName) {

        validateId(id);
        String validName = validateName(newName);

        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(RENAME)) {

            ps.setString(1, validName);
            ps.setInt(2, id);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            throw databaseError("Could not rename category " + id, e);
        }
    }


    // DELETE CATEGORY
    public boolean deleteById(int id) {

        validateId(id);

        try (Connection c = Db.connect();
             PreparedStatement ps = c.prepareStatement(DELETE)) {

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            throw databaseError("Could not delete category " + id, e);
        }
    }


    // VALIDATE CATEGORY NAME
    private String validateName(String name) {

        if (name == null || name.isBlank()) {
            throw new IllegalArgumentException(
                    "Category name is required"
            );
        }

        String validName = name.trim();

        if (validName.length() > 30) {
            throw new IllegalArgumentException(
                    "Category name cannot exceed 30 characters"
            );
        }

        return validName;
    }


    // VALIDATE CATEGORY ID
    private void validateId(int id) {

        if (id <= 0) {
            throw new IllegalArgumentException(
                    "Category ID must be positive"
            );
        }
    }


    // MAP RESULTSET TO CATEGORY
    private Category map(ResultSet rs) throws SQLException {

        return new Category(
                rs.getInt("id"),
                rs.getString("name")
        );
    }


    // CENTRALIZED DATABASE ERROR HANDLING
    private DataAccessException databaseError(
            String operation, SQLException e) {

        String state = e.getSQLState();
        String reason = "Unexpected database error";

        if (state != null) {

            switch (state) {

                case "23505":
                    reason = "Category name already exists or violates a unique constraint";
                    break;

                case "23503":
                    reason = "Operation blocked by a foreign key constraint. The category may be in use";
                    break;

                case "23502":
                    reason = "A required database value is missing";
                    break;

                case "23514":
                    reason = "A database check constraint was violated";
                    break;

                case "22001":
                    reason = "A value exceeds the allowed database length";
                    break;

                default:

                    if (state.startsWith("08")) {
                        reason = "Database connection failure";

                    } else if (state.startsWith("42")) {
                        reason = "Database query or schema error";

                    } else if (state.startsWith("22")) {
                        reason = "Invalid data value supplied to the database";
                    }
            }
        }

        String message = operation + ": " + reason;

        if (state != null) {
            message += " (SQLSTATE: " + state + ")";
        }

        return new DataAccessException(message, e);
    }
}