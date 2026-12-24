// Nexoria Executive KPI Report — Power Query (M)
// File paths have been replaced with a placeholder; point the source step at your copy of the challenge workbook.

// ---------- DimDate ----------
DimDate =
let
    Source = Excel.Workbook(File.Contents("<path to the challenge workbook>"), null, true),
    DimDate_Sheet = Source{[Item="DimDate",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimDate_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"MonthKey", Int64.Type}, {"MonthStartDate", type date}, {"Year", Int64.Type}, {"Quarter", type text}, {"MonthNumber", Int64.Type}, {"MonthName", type text}}),
    #"Reversed Rows" = Table.ReverseRows(#"Changed Type"),
    #"Changed Type1" = Table.TransformColumnTypes(#"Reversed Rows",{{"IsBoardSeason", Int64.Type}, {"FiscalYear", Int64.Type}, {"FiscalQuarter", type text}, {"MonthStartDate", type date}}),
    #"Renamed Columns" = Table.RenameColumns(#"Changed Type1",{{"MonthName", "Month"}, {"FiscalQuarter", "Fiscal Quarter"}})
in
    #"Renamed Columns"

// ---------- DimKPI ----------
DimKPI =
let
    Source = Excel.Workbook(File.Contents("<path to the challenge workbook>"), null, true),
    DimKPI_Sheet = Source{[Item="DimKPI",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimKPI_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"KPIKey", Int64.Type}, {"KPIName", type text}, {"KPICategory", type text}, {"Unit", type text}, {"FormatString", type any}, {"Polarity", type text}, {"ExecutiveRelevance", Int64.Type}, {"DefaultTargetType", type text}})
in
    #"Changed Type"

// ---------- DimOrg ----------
DimOrg =
let
    Source = Excel.Workbook(File.Contents("<path to the challenge workbook>"), null, true),
    DimOrg_Sheet = Source{[Item="DimOrg",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimOrg_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"OrgKey", Int64.Type}, {"Division", type text}, {"BusinessUnit", type text}, {"ProductLine", type text}, {"OrgNodeName", type text}, {"ExecutiveOwner", type text}, {"IsLeaf", Int64.Type}, {"OrgSort", Int64.Type}})
in
    #"Changed Type"

// ---------- DimRegion ----------
DimRegion =
let
    Source = Excel.Workbook(File.Contents("<path to the challenge workbook>"), null, true),
    DimRegion_Sheet = Source{[Item="DimRegion",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(DimRegion_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"RegionKey", Int64.Type}, {"Region", type text}, {"Subregion", type text}, {"Country", type text}, {"MarketTier", type text}, {"Currency", type text}, {"Latitude", type number}, {"Longitude", type number}})
in
    #"Changed Type"

// ---------- FactKPI_Monthly ----------
FactKPI_Monthly =
let
    Source = Excel.Workbook(File.Contents("<path to the challenge workbook>"), null, true),
    FactKPI_Monthly_Sheet = Source{[Item="FactKPI_Monthly",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(FactKPI_Monthly_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"MonthKey", Int64.Type}, {"OrgKey", Int64.Type}, {"RegionKey", Int64.Type}, {"Scenario", type text}, {"KPIKey", Int64.Type}, {"Value", type number}})
in
    #"Changed Type"

// ---------- Calculated Measures ----------
Calculated Measures =
let
    Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("i44FAA==", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Column1 = _t]),
    #"Removed Columns" = Table.RemoveColumns(Source,{"Column1"})
in
    #"Removed Columns"

// ---------- Revenue Measures ----------
Revenue Measures =
let
    Source = Table.FromRows(Json.Document(Binary.Decompress(Binary.FromText("i44FAA==", BinaryEncoding.Base64), Compression.Deflate)), let _t = ((type nullable text) meta [Serialized.Text = true]) in type table [Column1 = _t])
in
    Source
