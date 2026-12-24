let
    Origen = #"Order Details",
    #"Consultas combinadas" = Table.NestedJoin(Origen, {"OrderID"}, Orders, {"OrderID"}, "Orders", JoinKind.LeftOuter),
    #"Se expandió Orders" = Table.ExpandTableColumn(#"Consultas combinadas", "Orders", {"OrderDate", "ShippedDate"}, {"OrderDate", "ShippedDate"}),
    #"Personalizada agregada" = Table.AddColumn(#"Se expandió Orders", "Revenue", each [Quantity]*[UnitPrice]*(1-[Discount])),
    #"Columnas reordenadas" = Table.ReorderColumns(#"Personalizada agregada",{"OrderID", "ProductID", "UnitPrice", "Quantity", "Discount", "Revenue", "OrderDate", "ShippedDate"}),
    #"Tipo cambiado" = Table.TransformColumnTypes(#"Columnas reordenadas",{{"Revenue", Currency.Type}})
in
    #"Tipo cambiado"
