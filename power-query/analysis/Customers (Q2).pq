let
    Origen = Orders,
    #"Columnas quitadas" = Table.RemoveColumns(Origen,{"OrderDate", "ShippedDate", "Days to shipping", "EmployeeID"}),
    #"Consultas combinadas" = Table.NestedJoin(#"Columnas quitadas", {"CustomerID"}, Customers, {"CustomerID"}, "Customers", JoinKind.LeftOuter),
    #"Se expandió Customers" = Table.ExpandTableColumn(#"Consultas combinadas", "Customers", {"CompanyName"}, {"CompanyName"}),
    #"Consultas combinadas1" = Table.NestedJoin(#"Se expandió Customers", {"OrderID"}, #"Order Details", {"OrderID"}, "Order Details", JoinKind.RightOuter),
    #"Se expandió Order Details" = Table.ExpandTableColumn(#"Consultas combinadas1", "Order Details", {"ProductID", "UnitPrice", "Quantity", "Discount"}, {"ProductID", "UnitPrice", "Quantity", "Discount"}),
    #"Columnas reordenadas" = Table.ReorderColumns(#"Se expandió Order Details",{"OrderID", "ProductID", "UnitPrice", "Quantity", "Discount", "CustomerID", "CompanyName"}),
    #"Tipo cambiado" = Table.TransformColumnTypes(#"Columnas reordenadas",{{"Discount", Percentage.Type}}),
    #"Personalizada agregada" = Table.AddColumn(#"Tipo cambiado", "Revenue", each [UnitPrice]*[Quantity]*(1-[Discount])),
    #"Columnas reordenadas1" = Table.ReorderColumns(#"Personalizada agregada",{"OrderID", "ProductID", "UnitPrice", "Quantity", "Discount", "Revenue", "CustomerID", "CompanyName"}),
    #"Tipo cambiado1" = Table.TransformColumnTypes(#"Columnas reordenadas1",{{"Revenue", Currency.Type}})
in
    #"Tipo cambiado1"
