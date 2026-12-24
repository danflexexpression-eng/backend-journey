package com.example.billing.model;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Locale;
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

        // NORMALIZE INPUTS BEFORE VALIDATION
        customerCode = trimToNull(customerCode);
        firstName = trimToNull(firstName);
        lastName = trimToNull(lastName);
        city = trimToNull(city);
        state = trimToNull(state);
        address = trimToNull(address);
        phoneNumber = trimToNull(phoneNumber);
        email = trimToNull(email);

        // REQUIRED FIELD VALIDATION
        require(customerCode, "Customer code");
        require(firstName, "First name");
        require(lastName, "Last name");
        require(city, "City");
        require(state, "State");
        require(address, "Address");
        require(email, "Email");

        // NAME VALIDATION
        if (!firstName.matches("^\\p{L}[\\p{L} '-]*$")) {
            throw new IllegalArgumentException(
                    "First name contains invalid characters.");
        }

        if (!lastName.matches("^\\p{L}[\\p{L} '-]*$")) {
            throw new IllegalArgumentException(
                    "Last name contains invalid characters.");
        }

        // EMAIL VALIDATION
        if (!email.matches(
                "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {
            throw new IllegalArgumentException("Invalid email format.");
        }

        // PHONE NUMBER VALIDATION
        if (phoneNumber != null) {
            if (!phoneNumber.matches(
                    "^(0[789][01]\\d{8}|\\+234[789][01]\\d{8})$")) {
                throw new IllegalArgumentException(
                        "Invalid Nigerian phone number.");
            }
        }

        // ADDRESS VALIDATION
        if (!address.matches(".*[\\p{L}\\d].*")) {
            throw new IllegalArgumentException(
                    "Address must contain at least one letter or number.");
        }

        // CITY AND STATE VALIDATION
        if (!city.matches("^\\p{L}[\\p{L} '-]*$")) {
            throw new IllegalArgumentException(
                    "City contains invalid characters.");
        }

        if (!state.matches("^\\p{L}[\\p{L} '-]*$")) {
            throw new IllegalArgumentException(
                    "State contains invalid characters.");
        }

        // DATE OF BIRTH VALIDATION
        LocalDate today = LocalDate.now();

        if (dob != null && dob.isAfter(today)) {
            throw new IllegalArgumentException(
                    "Date of birth cannot be in the future.");
        }

        if (dob != null && dob.isAfter(today.minusYears(16))) {
            throw new IllegalArgumentException(
                    "Customer must be at least 16 years old.");
        }

        // CUSTOMER STATUS VALIDATION
        String status = (customerStatus == null || customerStatus.isBlank())
                ? "active"
                : customerStatus.trim().toLowerCase(Locale.ROOT);

        if (!status.equals("active") && !status.equals("inactive")) {
            throw new IllegalArgumentException(
                    "Invalid customer status. Allowed values are active and inactive.");
        }

        // FIELD ASSIGNMENTS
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
        this.customerStatus = status;
    }

    // HELPER METHODS
    private static String trimToNull(String value) {
        if (value == null || value.isBlank()) {
            return null;
        }
        return value.trim();
    }

    private static void require(String value, String field) {
        if (value == null) {
            throw new IllegalArgumentException(field + " is required.");
        }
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

    public LocalDateTime getCreatedAt() {
        return createdAt;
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