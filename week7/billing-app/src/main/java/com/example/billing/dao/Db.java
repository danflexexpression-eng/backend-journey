package com.example.billing.dao;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class Db {
    private static final Properties PROPS = load();

    private static Properties load() {
        try (InputStream in = Db.class.getResourceAsStream("/db.properties")) {
            if (in == null) {
                throw new IllegalStateException("db.properties not found in src/main/resources");
            }

            Properties p = new Properties();
            p.load(in);
            return p;

        } catch (IOException e) {
            throw new IllegalStateException("Could not read db.properties", e);
        }
    }

    private static String getRequiredProperty(String key) {
        String value = PROPS.getProperty(key);

        if (value == null || value.isBlank()) {
            throw new IllegalStateException("Missing database property: " + key);
        }

        return value;
    }

    public static Connection connect() throws SQLException {
        return DriverManager.getConnection(
                getRequiredProperty("db.url"),
                getRequiredProperty("db.user"),
                getRequiredProperty("db.password")
        );
    }
}