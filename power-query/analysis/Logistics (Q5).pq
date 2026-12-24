let
    Origen = Customers,
    #"Consultas combinadas" = Table.NestedJoin(Origen, {"CustomerID"}, Orders, {"CustomerID"}, "Orders", JoinKind.RightOuter),
    #"Se expandió Orders" = Table.ExpandTableColumn(#"Consultas combinadas", "Orders", {"OrderID", "OrderDate", "RequiredDate", "ShippedDate", "Days to shipping"}, {"OrderID", "OrderDate", "RequiredDate", "ShippedDate", "Days to shipping"}),
    #"Personalizada agregada2" = Table.AddColumn(#"Se expandió Orders", "MissingShippingDate", each if [ShippedDate] = null then 1 else 0),
    #"Personalizada agregada" = Table.AddColumn(#"Personalizada agregada2", "LateShipment", each if([ShippedDate]>[RequiredDate]) then 1 else 0)
in
    #"Personalizada agregada"
