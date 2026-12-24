let
    Origen = Odbc.DataSource("dsn=World", [HierarchicalNavigation=true]),
    northwind_Database = Origen{[Name="northwind",Kind="Database"]}[Data],
    Orders_Table = northwind_Database{[Name="Orders",Kind="Table"]}[Data],
    #"Otras columnas quitadas" = Table.SelectColumns(Orders_Table,{"OrderID", "CustomerID", "EmployeeID", "OrderDate", "ShippedDate"}),
    #"Personalizada agregada" = Table.AddColumn(#"Otras columnas quitadas", "Dias hasta envio", each [ShippedDate]-[OrderDate]),
    #"Tipo cambiado" = Table.TransformColumnTypes(#"Personalizada agregada",{{"Dias hasta envio", type number}}),
    #"Columnas con nombre cambiado" = Table.RenameColumns(#"Tipo cambiado",{{"Dias hasta envio", "Days to shipping"}}),
    #"Filas ordenadas" = Table.Sort(#"Columnas con nombre cambiado",{{"Days to shipping", Order.Descending}}),
    #"Filas agrupadas" = Table.Group(#"Filas ordenadas", {"OrderID"}, {{"Recuento", each Table.RowCount(_), Int64.Type}})
in
    #"Filas agrupadas"
