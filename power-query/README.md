# Northwind Power Query scripts

Each UTF-8 file contains one M expression. Use the filename without .pq as the Excel query name. These are standalone copies of the code. Editing them does not update Northwind.xlsx.

## Rebuild in a blank workbook

Configure the MySQL ODBC DSN World and connect to the Northwind database. Create a blank query for each file, paste its contents into the Advanced Editor and confirm. Use connection-only loading for source queries.

1. Create all six queries in source first.
2. Run validation checks as needed. The orphan check also references Orders.
3. Create the analysis queries and load their results to worksheets.

| Analysis | Required queries |
| --- | --- |
| Q1 | Order Details, Products, Categories |
| Q2 | Orders, Customers, Order Details |
| Q3 | Order Details, Orders |
| Q4 | Employees, Orders, Order Details |
| Q5 | Customers, Orders |

The scripts rebuild query results only. Open the original workbook for PivotTables, charts and dashboard layout. Viewing saved results does not require refreshing the database.
