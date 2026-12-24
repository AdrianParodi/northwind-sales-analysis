let
    Origen = Odbc.DataSource("dsn=World", [HierarchicalNavigation=true]),
    northwind_Database = Origen{[Name="northwind",Kind="Database"]}[Data],
    Customers_Table = northwind_Database{[Name="Customers",Kind="Table"]}[Data],
    #"Otras columnas quitadas" = Table.SelectColumns(Customers_Table,{"CustomerID", "CompanyName"}),
    #"Filas agrupadas" = Table.Group(#"Otras columnas quitadas", {"CustomerID"}, {{"Recuento", each Table.RowCount(_), Int64.Type}})
in
    #"Filas agrupadas"
