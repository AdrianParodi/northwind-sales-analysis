let
    Origen = Odbc.DataSource("dsn=World", [HierarchicalNavigation=true]),
    northwind_Database = Origen{[Name="northwind",Kind="Database"]}[Data],
    Products_Table = northwind_Database{[Name="Products",Kind="Table"]}[Data],
    #"Otras columnas quitadas" = Table.SelectColumns(Products_Table,{"ProductID", "ProductName", "CategoryID"}),
    #"Filas ordenadas" = Table.Sort(#"Otras columnas quitadas",{{"ProductID", Order.Ascending}}),
    #"Filas agrupadas" = Table.Group(#"Filas ordenadas", {"ProductID"}, {{"Recuento", each Table.RowCount(_), Int64.Type}})
in
    #"Filas agrupadas"
