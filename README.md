# Electronic Sales Analysis

Sales analysis of **20,000 electronics orders** (Sep 2023 - Sep 2024): revenue, products, customers, payments, shipping, and cancellations. Built with SQL Server, Python, and Power BI.

## Business Questions
- How much revenue do we make, and how much is lost to cancelled orders?
- Which products drive revenue and units sold?
- Who are our customers, and do loyalty members spend more?
- Which payment and shipping methods are used most?
- How do sales change by month and year?

## Dataset
- **Source:** Electronic sales orders (`ElectronicSales.xlsx`)
- **Size:** 20,000 rows × 16 columns, 12,136 unique customers, 10 SKUs
- **Period:** 24 Sep 2023 - 23 Sep 2024
- **Columns:** Purchase Date, Customer ID, Age, Gender, Loyalty Member, Product Type, SKU, Order Status, Payment Method, Shipping Type, Rating, Unit Price, Quantity, Total Price, Add-ons Purchased, Add-on Total
- **Cleaning:** missing `Gender` filled with "Not Available" (1 row) and missing `Add-ons Purchased` filled with "No Add-on" (4,868 rows); no duplicate rows; Day / Month / Year columns added in SQL

## Tools
| Tool | Used for |
|------|----------|
| SQL Server (T-SQL) | Cleaning, new date columns, KPIs, product / customer / payment analysis |
| Python (pandas, NumPy, matplotlib, seaborn) | Cleaning, EDA, monthly & yearly trends, customer and payment analysis |
| Power BI | Interactive dashboard with slicers (product, status, year, month) |
| Excel | Raw data |

## Process
1. **Data cleaning:** handled nulls, checked duplicates and data types, checked that `Total Price = Unit Price × Quantity`.
2. **Sales analysis:** total revenue, orders, units, average order value, monthly and yearly trends.
3. **Product analysis:** revenue, quantity, average price, and revenue share by product and SKU.
4. **Customer analysis:** top spenders, age, gender, loyalty members vs. non-members.
5. **Payment & shipping analysis:** usage and revenue by method.
6. **Dashboard:** summarized everything in Power BI.

## Key Findings
> **Note on revenue:** the Power BI dashboard and SQL "Total Sales" include **all orders**. The Python notebook uses **completed orders only**. Both are shown below.

- **Revenue:** **63.6M** across all orders (dashboard), of which **42.6M** is from completed orders and **21.0M** from cancelled orders.
- **Cancellations:** **32.8%** of orders were cancelled, and the rate is almost the same for every product (32.3%-33.1%), so it is a company-wide issue, not a product issue.
- **Orders & value:** 20,000 orders, average order value about **3,174** (completed), 73,650 units sold (completed).
- **Products (completed revenue):** Smartphone leads with **33.8%** (14.4M), then Smartwatch 22.0%, Laptop 19.6%, Tablet 18.1%, and Headphones 6.4%. Headphones also have the lowest average price (about 2,009 per order).
- **Customers:** average age **49** (range 18-80). Men and women spend almost the same (21.4M vs. 21.3M).
- **Loyalty program:** members are **21.7%** of orders, and their average order (3,116) is slightly **lower** than non-members (3,190), so the program is not driving higher spend.
- **Repeat buyers:** 12,136 customers placed 20,000 orders, so many customers buy more than once.
- **Payments (all orders):** PayPal 29.87% and Credit Card 29.74% together make up about 60% of revenue.
- **Shipping (all orders):** Standard is the most used at 33.56% of revenue; Same Day and Expedited are about 19.5% each.
- **Add-ons:** 1.24M in add-on revenue; about 76% of orders include at least one add-on.
- **Satisfaction:** average rating is **3.09 / 5**; Smartphone is highest at 3.32.
- **Time:** the data covers only about 3 months of 2023, so the 2023 vs. 2024 gap (4.5M vs. 38.1M completed) reflects the date range, not real growth. January 2024 is the peak month (4.5M completed).

## Dashboard
![Overview](Screenshots/Overview.png)

Full dashboard export: [Electronic_Sales.pdf ](PowerBI/Electronic_Sales.pdf)

## Project Structure
```
## Project Structure
```text
├── Data/
│   └── ElectronicSales.xlsx                 # Raw dataset
├── Python/
│   └── Electronic_Sales.ipynb           # Python EDA notebook
├── SQL/
│   └── ECommerce_Sales.sql              # SQL Server analysis queries
├── PowerBI/
│   ├── Electronic_Sales.pbix            # Interactive Power BI dashboard
│   └── Electronic_Sales.pdf             # Dashboard PDF export
├── Screenshots/
│   └── Overview.png                     # High-resolution dashboard image
└── README.md                            # Project documentation
```

## How to Run
1. **SQL:** import the Excel file into SQL Server as `ElectronicSales` and run `Electronic_Sales.sql`.
2. **Python:** `pip install pandas numpy matplotlib seaborn openpyxl`, open the notebook, and update the file path in the first cell.
3. **Power BI:** open the `.pbix` file in Power BI Desktop.

## Author
**Mustafa Hamdy**: Junior Data Analyst
mustafahamdy1010@gmail.com
