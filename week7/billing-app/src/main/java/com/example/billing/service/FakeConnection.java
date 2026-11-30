package com.example.billing.service;

public class FakeConnection implements AutoCloseable {
    public FakeConnection() {
        System.out.println("connection opened");
    }

    public void query(boolean fail) {
        System.out.println("running query");
        if (fail) {
            throw new IllegalStateException("query failed");
        }
    }

    @Override
    public void close() {
        System.out.println("connection closed");
    }
}