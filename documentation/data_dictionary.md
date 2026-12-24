# Data dictionary

Columns as loaded into the model.

## DimDate

| Column | Type |
|---|---|
| MonthKey | int64 |
| MonthStartDate | dateTime |
| Year | int64 |
| Quarter | string |
| MonthNumber | int64 |
| Month | string |
| YearMonth | string |
| IsBoardSeason | int64 |
| FiscalYear | int64 |
| Fiscal Quarter | string |
| Quarterr | string (calculated) |
| YearQuarterSort | double (calculated) |

## DimKPI

| Column | Type |
|---|---|
| KPIKey | int64 |
| KPIName | string |
| KPICategory | string |
| Unit | string |
| FormatString | string |
| Polarity | string |
| ExecutiveRelevance | int64 |
| DefaultTargetType | string |

## DimOrg

| Column | Type |
|---|---|
| OrgKey | int64 |
| Division | string |
| BusinessUnit | string |
| ProductLine | string |
| OrgNodeName | string |
| ExecutiveOwner | string |
| IsLeaf | int64 |
| OrgSort | int64 |
| Priority Sort Column | int64 (calculated) |

## DimRegion

| Column | Type |
|---|---|
| RegionKey | int64 |
| Region | string |
| Subregion | string |
| Country | string |
| MarketTier | string |
| Currency | string |
| Latitude | double |
| Longitude | double |

## FactKPI_Monthly

| Column | Type |
|---|---|
| MonthKey | int64 |
| OrgKey | int64 |
| RegionKey | int64 |
| Scenario | string |
| KPIKey | int64 |
| Value | double |

## Calculated Measures

| Column | Type |
|---|---|
| Column | int64 (calculated) |

## Revenue Measures

| Column | Type |
|---|---|
| Column1 | string |

## Relationships

| From | To | Active |
|---|---|---|
| FactKPI_Monthly[MonthKey] | DimDate[MonthKey] | yes |
| FactKPI_Monthly[KPIKey] | DimKPI[KPIKey] | yes |
| FactKPI_Monthly[OrgKey] | DimOrg[OrgKey] | yes |
| FactKPI_Monthly[RegionKey] | DimRegion[RegionKey] | yes |
