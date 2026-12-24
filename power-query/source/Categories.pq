let
    Origen = Odbc.DataSource("dsn=World", [HierarchicalNavigation=true]),
    northwind_Database = Origen{[Name="northwind",Kind="Database"]}[Data],
    Categories_Table = northwind_Database{[Name="Categories",Kind="Table"]}[Data],
    #"Otras columnas quitadas" = Table.SelectColumns(Categories_Table,{"CategoryID", "CategoryName", "Description"})
in
    #"Otras columnas quitadas"
