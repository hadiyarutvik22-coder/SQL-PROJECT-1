[README.md](https://github.com/user-attachments/files/36079997/README.md)
# 🛒 DataDigger — SQL Sales & Order Management Project

A beginner-friendly MySQL database project for managing customers, products, orders, and order details. The project demonstrates table creation, relationships, sample data insertion, updates, filtering, aggregate functions, sorting, subqueries, and joins.

## 📌 Project overview

The database is named **DataDigger** and contains four related tables:

| Table | Purpose |
|---|---|
| `Customers` | Stores customer names, email addresses, and addresses |
| `Orders` | Stores customer orders, dates, and total amounts |
| `Products` | Stores product names, prices, and stock quantities |
| `OrderDetails` | Connects orders to products and stores quantity/subtotal |

## 🧰 Requirements

- MySQL Server 8.x (or a compatible MySQL version)
- MySQL Workbench, phpMyAdmin, or another MySQL client

## ▶️ How to run

1. Start your MySQL server and open your SQL client.
2. Create the database once:

   ```sql
   CREATE DATABASE DataDigger;
   ```

3. Select/open the database:

   ```sql
   USE DataDigger;
   ```

4. Open **`SQL PROJECT-1.sql`** and execute the script.
5. Run the `SELECT` queries in the script to inspect the results.

> **Important:** The supplied SQL script begins with `USE DataDigger;`, so the database must exist before you run it. If you already created it, skip step 2.

## 🧱 Database structure

- `Customers.CustomerID` is the primary key.
- `Orders.OrderID` is the primary key; `Orders.CustomerID` references `Customers.CustomerID`.
- `Products.ProductID` is the primary key.
- `OrderDetails.OrderDetailID` is the primary key; it references both `Orders.OrderID` and `Products.ProductID`.

These foreign keys connect each order to a customer and each order-detail row to an order and product.

## 🧪 SQL concepts demonstrated

- `CREATE TABLE` with primary keys, `AUTO_INCREMENT`, `NOT NULL`, and `UNIQUE`
- `FOREIGN KEY` relationships
- `INSERT INTO` sample customer, product, order, and order-detail records
- `SELECT`, `WHERE`, `BETWEEN`, and date filtering
- `UPDATE` statements
- `ORDER BY` and `LIMIT`
- Aggregate functions: `MAX()`, `MIN()`, `AVG()`, and `SUM()`
- `JOIN` and `LEFT JOIN`
- `GROUP BY`
- Subqueries to find the highest- and lowest-priced products

## 📊 Screenshots / output previews

The images below are **readable previews made from the CSV result files supplied with this project**. They are not direct screenshots of MySQL Workbench.

### 1. Customer order report

![Customer order report](screenshots/01_customer_orders.png)

### 2. Orders table

![Orders table](screenshots/02_orders_table.png)

### 3. Product inventory

![Product inventory](screenshots/03_product_inventory.png)

### 4. Order amount statistics

![Order amount statistics](screenshots/04_order_statistics.png)

## 📁 Project files

- `SQL PROJECT-1.sql` — database schema, sample data, and SQL queries
- `1.csv` to `10.csv` — exported query-result data supplied with the project
- `screenshots/` — visual previews of selected CSV query results

## 🎯 Learning outcome

After completing this project, you can understand how to create a relational database, connect tables using primary and foreign keys, insert and update records, and retrieve useful sales information with SQL queries.

---

**Made for SQL practice and learning.** 💻📚
