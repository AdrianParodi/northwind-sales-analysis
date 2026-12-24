let
    Origen = #"Order Details",
    #"Consultas combinadas" = Table.NestedJoin(Origen, {"ProductID"}, Products, {"ProductID"}, "Products", JoinKind.LeftOuter),
    #"Se expandió Products" = Table.ExpandTableColumn(#"Consultas combinadas", "Products", {"ProductName", "CategoryID"}, {"ProductName", "CategoryID"}),
    #"Consultas combinadas1" = Table.NestedJoin(#"Se expandió Products", {"CategoryID"}, Categories, {"CategoryID"}, "Categories", JoinKind.LeftOuter),
    #"Se expandió Categories" = Table.ExpandTableColumn(#"Consultas combinadas1", "Categories", {"CategoryName"}, {"CategoryName"}),
    #"Personalizada agregada" = Table.AddColumn(#"Se expandió Categories", "Income", each [UnitPrice]*[Quantity]*(1-[Discount])),
    #"Tipo cambiado" = Table.TransformColumnTypes(#"Personalizada agregada",{{"Income", Currency.Type}, {"UnitPrice", Currency.Type}, {"Discount", Percentage.Type}})
in
    #"Tipo cambiado"
