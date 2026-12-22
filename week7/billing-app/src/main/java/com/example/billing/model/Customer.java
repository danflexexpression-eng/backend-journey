package com.example.billing.model;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Objects;

public class Customer {

    private final int id;
    private final String customerCode;
    private final String firstName;
    private final String lastName;
    private final String city;
    private final String state;
    private final String address;
    private final String phoneNumber;
    private final LocalDate dob;
    private final String email;
    private final LocalDateTime createdAt;
    private final String customerStatus;


    public Customer(
            int id,
            String customerCode,
            String firstName,
            String lastName,
            String city,
            String state,
            String address,
            String phoneNumber,
            LocalDate dob,
            String email,
            LocalDateTime createdAt,
            String customerStatus) {

        //input validation
        if (firstName == null || firstName.isBlank()) {
            throw new IllegalArgumentException("First name is required.");
        }
        if (lastName == null || lastName.isBlank()) {
            throw new IllegalArgumentException("Last name is required.");
        }
        if (!firstName.matches("^\\p{L}[\\p{L} '-]*$")) {
            throw new IllegalArgumentException("First name contains invalid characters.");
        }

        if (!lastName.matches("^\\p{L}[\\p{L} '-]*$")) {
            throw new IllegalArgumentException("Last name contains invalid characters.");
        }
        if (customerCode == null || customerCode.isBlank()) {
            throw new IllegalArgumentException("Customer code is required.");
        }
        if (email == null || email.isBlank()) {
            throw new IllegalArgumentException("Email is required.");
        }
        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {
            throw new IllegalArgumentException("Invalid email format.");
        }
        if (phoneNumber != null && !phoneNumber.isBlank()) {
            if (!phoneNumber.matches("^(0[789][01]\\d{8}|\\+234[789][01]\\d{8})$")) {
                throw new IllegalArgumentException("Invalid Nigerian phone number.");
            }
        }
        if (address == null || address.isBlank()) {
            throw new IllegalArgumentException("Address is required.");
        }
        if (!address.matches(".*[\\p{L}\\d].*")) {
            throw new IllegalArgumentException("Address must contain at least one letter or number.");
        }
        if (city == null || city.isBlank()) {
            throw new IllegalArgumentException("City is required.");
        }
        if (state == null || state.isBlank()) {
            throw new IllegalArgumentException("State is required.");
        }
        if (!city.matches("^\\p{L}[\\p{L} '-]*$")) {
            throw new IllegalArgumentException("City contains invalid characters.");
        }
        if (!state.matches("^\\p{L}[\\p{L} '-]*$")) {
            throw new IllegalArgumentException("State contains invalid characters.");
        }
        this.id = id;
        this.customerCode = customerCode;
        this.firstName = firstName;
        this.lastName = lastName;
        this.city = city;
        this.state = state;
        this.address = address;
        this.phoneNumber = phoneNumber;
        this.dob = dob;
        this.email = email;
        this.createdAt = createdAt;
        this.customerStatus = (customerStatus == null || customerStatus.isBlank())
                ? "active"
                : customerStatus;
    }

    // GETTERS
    public int getId() {
        return id;
    }
    public String getCustomerCode() {
        return customerCode;
    }
    public String getFirstName() {
        return firstName;
    }
    public String getLastName() {
        return lastName;
    }
    public String getCity() {
        return city;
    }
    public String getState() {
        return state;
    }
    public String getAddress() {
        return address;
    }
    public String getPhoneNumber() {
        return phoneNumber;
    }
    public LocalDate getDob() {
        return dob;
    }
    public String getEmail() {
        return email;
    }
    public String getCustomerStatus() {
        return customerStatus;
    }

    // STRING REPRESENTATION
    @Override
    public String toString() {
        return "Customer{" +
                "id=" + id +
                ", customerCode='" + Objects.toString(customerCode, "None") + '\'' +
                ", firstName='" + Objects.toString(firstName, "None") + '\'' +
                ", lastName='" + Objects.toString(lastName, "None") + '\'' +
                ", city='" + Objects.toString(city, "None") + '\'' +
                ", state='" + Objects.toString(state, "None") + '\'' +
                ", address='" + Objects.toString(address, "None") + '\'' +
                ", phoneNumber='" + Objects.toString(phoneNumber, "None") + '\'' +
                ", dob=" + Objects.toString(dob, "None") +
                ", email='" + Objects.toString(email, "None") + '\'' +
                ", createdAt=" + Objects.toString(createdAt, "None") +
                ", customerStatus='" + Objects.toString(customerStatus, "None") + '\'' +
                '}';
    }

    // EQUALITY CHECK
    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Customer customer = (Customer) o;
        return id == customer.id
                && Objects.equals(customerCode, customer.customerCode)
                && Objects.equals(firstName, customer.firstName)
                && Objects.equals(lastName, customer.lastName)
                && Objects.equals(city, customer.city)
                && Objects.equals(state, customer.state)
                && Objects.equals(address, customer.address)
                && Objects.equals(phoneNumber, customer.phoneNumber)
                && Objects.equals(dob, customer.dob)
                && Objects.equals(email, customer.email)
                && Objects.equals(createdAt, customer.createdAt)
                && Objects.equals(customerStatus, customer.customerStatus);
    }

    // HASH CODE
    @Override
    public int hashCode() {
        return Objects.hash(
                id,
                customerCode,
                firstName,
                lastName,
                city,
                state,
                address,
                phoneNumber,
                dob,
                email,
                createdAt,
                customerStatus
        );
    }
}