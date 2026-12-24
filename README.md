# Northwind Sales & Logistics Analysis

How concentrated are Northwind’s sales, and how reliably does the company ship orders? This Excel project connects six MySQL tables through Power Query to analyze **830 orders** across **89 customers** from July 1996 to May 1998.

[Download the Excel workbook](https://github.com/AdrianParodi/northwind-sales-analysis/raw/refs/heads/main/Northwind.xlsx) · [Explore the Power Query code](power-query/README.md) · [View the data model](images/data-model.png)

![Northwind dashboard showing monthly revenue, leading categories, customers, markets and shipping performance](images/dashboard.png)

## Business findings

| Business question | Finding |
| --- | --- |
| Which categories drive sales? | Beverages led with **$286,527**, followed by Dairy Products at **$251,331**. Together they accounted for 39.7% of revenue. |
| How dependent is Northwind on its largest customers? | QUICK-Stop, Save-a-lot Markets and Ernst Handel generated **25.6%** of total revenue. |
| How fast did sales grow? | January–April revenue rose **121%** year over year, from $203,579 in 1997 to $449,873 in 1998. |
| How concentrated were sales across the team? | Peacock, Leverling and Davolio generated approximately **53%** of 1997 revenue, the only full calendar year in the dataset. |
| How reliably did orders ship? | Orders with a recorded shipment took **8.49 days** on average to ship. Of 809 dated shipments, **37 (4.57%)** shipped after the required date. |

The full dataset accounts for **$1,354,458.59** in revenue. The monthly trend chart ends in April 1998 because the last order is dated May 6. The full-period totals include those May orders.

## Product concentration

![Pareto chart showing cumulative revenue crossing the 80% threshold at product 36 out of 77](images/pareto-analysis.png)

The top 35 products generated 79.25% of revenue. Adding the 36th brought the share to **80.27%**. That means Northwind needed nearly half its catalog to reach the 80% threshold.

For inventory planning, these 36 products are a starting point for reviewing stock availability. A decision to discontinue lower-ranked products would also require margin, inventory cost and demand data.

## Data model

![Relationships between Customers, Employees, Orders, Order Details, Products and Categories](images/data-model.png)

The analysis uses two levels of detail to avoid counting the same order more than once.

- **Sales** are calculated across 2,155 order lines. Each line is identified by the combination of `OrderID` and `ProductID`. The selling price comes from the order line.
- **Logistics** is measured across 830 individual orders. Each order contributes once, regardless of how many products it contains.

### Data preparation and validation

The [source queries](power-query/source/) retrieve six tables from MySQL through ODBC. The [validation queries](power-query/validation/) check for duplicate keys and order lines without a matching order. The [analysis queries](power-query/analysis/) join the tables and calculate metrics for Excel PivotTables and charts.

| Check | Result |
| --- | --- |
| Order-line uniqueness | All 2,155 order and product combinations are unique. |
| Referential integrity | A left anti join found no order lines without a matching order. |
| Revenue reconciliation | Product, customer, monthly source and employee datasets each sum to $1,354,458.59 before report filters. |
| Missing shipment dates | 21 of 830 orders (2.53%) have no recorded shipping date. These orders are reported separately and excluded from shipping time and late shipment calculations. |

### Metric definitions

- **Revenue** = `UnitPrice × Quantity × (1 − Discount)`. All recorded discounts are zero in this extract.
- **Time to ship** = calendar days from `OrderDate` to `ShippedDate`. This measures dispatch time. Delivery dates are unavailable.
- **Late shipment** = `ShippedDate > RequiredDate`. The denominator includes only orders with a recorded shipping date.

## Explore the workbook

1. Download [Northwind.xlsx](Northwind.xlsx) and open it in desktop Excel. The workbook was built in Excel 2016 and contains saved results that can be viewed without refreshing the connection.
2. Start on **Dashboard** for an overview. Open **Q1-results** through **Q5-results** for products, customers, monthly trends, sales staff and logistics, respectively.
3. Use the corresponding **Q1-data** through **Q5-data** sheets to inspect the records behind each analysis.

### Refreshing the data

Refreshing requires a MySQL ODBC driver, a local ODBC data source named `World` and access to the [Northwind sample database hosted by CTU in Prague](https://relational.fel.cvut.cz/dataset/Northwind). The external server may be unavailable. If a refresh fails, reopen the saved workbook without refreshing to explore the existing results.

The [Power Query guide](power-query/README.md) explains how to rebuild the queries in a blank workbook. The 16 M scripts reproduce the query logic. The dashboard layout, PivotTables and charts are stored in the Excel workbook.
