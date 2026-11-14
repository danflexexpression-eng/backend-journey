# Shop Billing Database (PostgreSQL)

A relational database for a small shop. Customers buy products and receive invoices. Each invoice lists items, can be paid in parts, and is created by a staff member. Suppliers deliver stock, and every delivery is logged. The design is in third normal form (3NF) and built in PostgreSQL 17.

![ERD](shop-erd.png)

## Tables

| Table | Purpose |
|---|---|
| `product_categories` | Product groups such as Food or Electronics. Names are unique. |
| `invoice_status` | The allowed invoice statuses (unpaid, partly_paid, paid, cancelled). |
| `customers_shop` | People who buy. Unique customer code, phone and email. |
| `staff_shop` | Employees who create invoices. Status is active or non_active. |
| `suppliers_shop` | Companies that supply products. Unique code, phone and email. |
| `products_shop` | Items for sale, with price, stock and a category. |
| `invoices_shop` | One row per invoice: customer, staff member, status, date. |
| `invoice_items_shop` | One row per product on an invoice, with quantity and the price charged. |
| `payments_shop` | Payments against an invoice. One invoice can have many payments. |
| `supplies_shop` | Delivery log: which supplier delivered which product, when, how many, at what cost. |

## Relationships

- One customer has many invoices (`invoices_shop.customer_id`).
- One staff member creates many invoices (`invoices_shop.staff_id`).
- One status applies to many invoices (`invoices_shop.invoice_status_id`).
- One invoice has many items (`invoice_items_shop.invoice_id`).
- One product appears on many invoice items (`invoice_items_shop.product_id`).
- One invoice has many payments (`payments_shop.invoice_id`).
- One category has many products (`products_shop.category_id`).
- One supplier has many deliveries, and one product has many deliveries (`supplies_shop.supplier_id`, `supplies_shop.product_id`).

Invoices and products are many-to-many, and `invoice_items_shop` is the table that links them.

## Rules enforced by the database

- Every foreign key is required (`NOT NULL`).
- Emails, phone numbers, codes and invoice numbers are unique.
- Prices and costs cannot be negative. Stock cannot be negative.
- Item quantity, payment amount and delivery quantity must be above 0.
- The same product cannot appear twice on one invoice (`UNIQUE (invoice_id, product_id)`).
- Payment method is card, cash or transfer. Payment status is pending, complete or failed.
- Staff status is active or non_active.

## Design decisions

1. **The invoice total is calculated, not stored.** A stored total can disagree with the items. The view `invoice_balances` calculates total, paid and balance for every invoice.
2. **`sales_price` is stored on each invoice item.** Product prices change over time, and an old invoice must keep the price that was charged.
3. **Categories and statuses are lookup tables.** A foreign key blocks invalid values and keeps names in one place.
4. **`supplies_shop` is a delivery log.** The same supplier can deliver the same product many times, so there is no unique supplier and product pair.
5. **Totals add up each child table separately.** Joining items and payments together would repeat rows and double count.

## How to rebuild

1. Create an empty database in PostgreSQL.
2. Run `shop-schema.sql` to create the tables and the view.
3. Run the seed block from `week6.sql` (the section "Day 4: seed data") to load sample data.
4. Check the balances: `SELECT * FROM invoice_balances;`

All tables live in the `shop` schema. If a query says a table does not exist, run `SET search_path TO shop;` first.

## Files

- `shop-erd.png`: the diagram generated from the database.
- `shop-schema.sql`: the schema export.
- `week6.sql`: the practice script with sample data and tests.
