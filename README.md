# Grocery Store Management System — SQL & Business Analysis

**Author:** Jagadheesh C. Chamakuri  
**Email:** [chamakurijagadheesh@gmail.com](mailto:chamakurijagadheesh@gmail.com)  
**Database:** MySQL 8.0+  
**Project type:** Personal SQL project  
**Domain:** Retail / Grocery

## Project overview

This project designs a relational database for a grocery store and uses SQL to explore customers, products, suppliers, employees, orders, and order-line transactions. It demonstrates relational database design, key constraints, multi-table joins, aggregation, subqueries, date-based analysis, and basic data-quality checks.

The database contains seven related tables and the supplied CSV dataset contains:

| Dataset / table | Rows | Purpose |
|---|---:|---|
| `categories` | 5 | Product categories |
| `customers` | 200 | Customer names and addresses |
| `employees` | 10 | Store employee details |
| `suppliers` | 5 | Supplier names and addresses |
| `products` | 50 | Products, prices, suppliers, and categories |
| `orders` | 300 | Customer orders handled by employees |
| `order_details` | 600 | Products, quantities, unit prices, and line totals |

## Business goals

- Understand customer order activity and purchasing value.
- Identify products and categories with stronger sales volume and revenue.
- Review order counts and monthly sales trends.
- Compare supplier contributions to product sales.
- Explore employee order-handling and sales value.
- Check order-line calculations and basic relational data quality.

## Repository structure

```text
Grocery-Store-Management-SQL/
├── data/
│   ├── Categories.csv
│   ├── Customers.csv
│   ├── OrderDetails.csv
│   ├── Orders.csv
│   ├── Products.csv
│   ├── Store_Employees.csv
│   └── Suppliers.csv
├── sql/
│   ├── 01_create_database.sql
│   └── 02_business_analysis_queries.sql
└── README.md
```

## Database schema and relationships

The schema uses primary keys to identify records and foreign keys to connect related tables.

```mermaid
erDiagram
    SUPPLIERS ||--o{ PRODUCTS : supplies
    CATEGORIES ||--o{ PRODUCTS : groups
    CUSTOMERS ||--o{ ORDERS : places
    EMPLOYEES ||--o{ ORDERS : handles
    ORDERS ||--o{ ORDER_DETAILS : contains
    PRODUCTS ||--o{ ORDER_DETAILS : appears_in

    SUPPLIERS {
        int SupplierID PK
        varchar SupplierName
        text Address
    }
    CATEGORIES {
        int CategoryID PK
        varchar CategoryName
    }
    CUSTOMERS {
        int CustomerID PK
        varchar Name
        text Address
    }
    EMPLOYEES {
        int EmployeeID PK
        varchar Name
        varchar HireDate
    }
    PRODUCTS {
        int ProductID PK
        varchar Name
        int SupplierID FK
        int CategoryID FK
        decimal Price
    }
    ORDERS {
        int OrderID PK
        int CustomerID FK
        int EmployeeID FK
        varchar OrderDate
    }
    ORDER_DETAILS {
        int OrderDetailID PK
        int OrderID FK
        int ProductID FK
        int Quantity
        decimal PriceEach
        decimal TotalPrice
    }
```

## Tools and SQL concepts

- MySQL 8.0+
- Relational database design
- `CREATE DATABASE`, `CREATE TABLE`, primary keys, and foreign keys
- `SELECT`, `WHERE`, `ORDER BY`, and `GROUP BY`
- `INNER JOIN` and `LEFT JOIN`
- Aggregate functions: `COUNT`, `SUM`, `AVG`, `MIN`, and `MAX`
- Subqueries and derived tables
- Date conversion and date-based grouping
- Data-quality validation

## How to run the project

### 1. Set up MySQL

Install MySQL Server 8.0 or later and open MySQL Workbench (or another MySQL client). The SQL scripts are written for MySQL.

### 2. Create the database and tables

Open and execute:

```text
sql/01_create_database.sql
```

This creates the `grocery_store_db` database and its seven tables. **Note:** the setup script drops existing tables with these names before recreating them. Do not run it against a database containing data you need to keep.

### 3. Import the CSV files

Use MySQL Workbench's **Table Data Import Wizard**. Import each CSV into the matching table, in this order so referenced parent records exist first:

1. `data/Suppliers.csv` → `suppliers`
2. `data/Categories.csv` → `categories`
3. `data/Store_Employees.csv` → `employees`
4. `data/Customers.csv` → `customers`
5. `data/Products.csv` → `products`
6. `data/Orders.csv` → `orders`
7. `data/OrderDetails.csv` → `order_details`

Map the CSV headers to the identically named table columns. The CSV files use headers such as `SupplierID`, `Name`, and `OrderDate`; the SQL table column names intentionally match those headers. Import the IDs from the CSV files as supplied, including `OrderDetailID`.

### 4. Run the analysis queries

After importing the data, open and execute:

```text
sql/02_business_analysis_queries.sql
```

The script is organized into customer insights, product performance, sales and order trends, supplier contribution, employee performance, order-detail analysis, and data-quality checks. Run individual sections as needed to inspect each result set.

## Key analysis questions

1. How many unique customers have placed orders, and who are the top customers by purchase value?
2. Which products sell the most units and generate the most revenue?
3. What are the order-volume and revenue trends by month?
4. Which suppliers contribute the most product sales revenue?
5. Which employees handle the most orders and sales value?
6. Does each order-detail line's stored total match `Quantity × PriceEach`?

## Data notes and limitations

- `OrderDate` and `HireDate` are stored as `VARCHAR(20)` because the supplied CSV dates use the `M/D/YYYY` format. The analysis queries convert them with `STR_TO_DATE(..., '%c/%e/%Y')` when date operations are needed.
- `Price`, `PriceEach`, and `TotalPrice` are stored as `DECIMAL(12,2)`. The CSV values contain more than two decimal places in some rows, so importing into these columns rounds values to two decimal places.
- The available tables record products and sales transactions; they do **not** include stock quantities or inventory movements. Therefore, this project does not calculate live inventory levels or stock replenishment.
- Revenue in this project is calculated from the `TotalPrice` values in `order_details`. It should be interpreted as recorded sales value in this dataset, not audited accounting revenue.
- The SQL file is a learning and portfolio project, not a production-ready point-of-sale or inventory application.

## Author

**Jagadheesh Chamakuri**  
Email: [chamakurijagadheesh@gmail.com](mailto:chamakurijagadheesh@gmail.com)

---

If you find this project useful, feel free to star the repository.

