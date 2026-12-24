let
    Origen = Odbc.DataSource("dsn=World", [HierarchicalNavigation=true]),
    northwind_Database = Origen{[Name="northwind",Kind="Database"]}[Data],
    #"Order Details_Table" = northwind_Database{[Name="Order Details",Kind="Table"]}[Data],
    #"Otras columnas quitadas" = Table.SelectColumns(#"Order Details_Table",{"OrderID", "ProductID", "UnitPrice", "Quantity", "Discount"}),
    #"Filas ordenadas" = Table.Sort(#"Otras columnas quitadas",{{"UnitPrice", Order.Descending}, {"Quantity", Order.Descending}}),
    #"Filas agrupadas" = Table.Group(#"Filas ordenadas", {"OrderID", "ProductID"}, {{"Recuento", each Table.RowCount(_), Int64.Type}})
in
    #"Filas agrupadas"
