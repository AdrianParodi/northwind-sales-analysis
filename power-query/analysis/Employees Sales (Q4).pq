let
    Origen = Employees,
    #"Consultas combinadas" = Table.NestedJoin(Origen, {"EmployeeID"}, Orders, {"EmployeeID"}, "Orders", JoinKind.LeftOuter),
    #"Se expandió Orders" = Table.ExpandTableColumn(#"Consultas combinadas", "Orders", {"OrderID", "OrderDate"}, {"OrderID", "OrderDate"}),
    #"Consultas combinadas1" = Table.NestedJoin(#"Se expandió Orders", {"OrderID"}, #"Order Details", {"OrderID"}, "Order Details", JoinKind.LeftOuter),
    #"Se expandió Order Details" = Table.ExpandTableColumn(#"Consultas combinadas1", "Order Details", {"UnitPrice", "Quantity", "Discount"}, {"UnitPrice", "Quantity", "Discount"}),
    #"Personalizada agregada" = Table.AddColumn(#"Se expandió Order Details", "Revenue", each [UnitPrice]*[Quantity]*(1-[Discount])),
    #"Columnas quitadas" = Table.RemoveColumns(#"Personalizada agregada",{"UnitPrice", "Quantity", "Discount"}),
    #"Tipo cambiado" = Table.TransformColumnTypes(#"Columnas quitadas",{{"Revenue", Currency.Type}, {"EmployeeID", type text}, {"OrderID", type text}})
in
    #"Tipo cambiado"
