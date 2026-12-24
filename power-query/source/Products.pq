let
    Origen = Odbc.DataSource("dsn=World", [HierarchicalNavigation=true]),
    northwind_Database = Origen{[Name="northwind",Kind="Database"]}[Data],
    Products_Table = northwind_Database{[Name="Products",Kind="Table"]}[Data],
    #"Otras columnas quitadas" = Table.SelectColumns(Products_Table,{"ProductID", "ProductName", "CategoryID"}),
    #"Filas ordenadas" = Table.Sort(#"Otras columnas quitadas",{{"ProductID", Order.Ascending}}),
    #"Valor reemplazado" = Table.ReplaceValue(#"Filas ordenadas","Cte de Blaye","Côte de Blaye",Replacer.ReplaceText,{"ProductName"}),
    #"Valor reemplazado1" = Table.ReplaceValue(#"Valor reemplazado","Thringer Rostbratwurst","Thüringer Rostbratwurst",Replacer.ReplaceText,{"ProductName"})
in
    #"Valor reemplazado1"
