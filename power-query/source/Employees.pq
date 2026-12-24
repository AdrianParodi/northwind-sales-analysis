let
    Origen = Odbc.DataSource("dsn=World", [HierarchicalNavigation=true]),
    northwind_Database = Origen{[Name="northwind",Kind="Database"]}[Data],
    Employees_Table = northwind_Database{[Name="Employees",Kind="Table"]}[Data],
    #"Otras columnas quitadas" = Table.SelectColumns(Employees_Table,{"EmployeeID", "LastName", "FirstName", "Country"})
in
    #"Otras columnas quitadas"
