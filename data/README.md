# Data

The report uses the ZoomCharts 4U Report Challenge (April 2026) dataset, `Executive KPI Dataset.xlsx`. It is a synthetic dataset for the fictional Nexoria Group, provided by the challenge organisers.

**The dataset is not included in this repository.** Download it from the challenge page.

| Sheet | Rows | Grain |
|---|---|---|
| FactKPI_Monthly | 440,640 | Month × product line × country × scenario (Actual, Budget, Forecast) × KPI: value |
| DimKPI | 10 | KPI: category, unit, polarity (higher or lower is better), default target |
| DimDate | 24 | Month, April 2024 – March 2026: calendar and fiscal year and quarter, board-season flag |
| DimOrg | 18 | Product line: business unit, division, executive owner |
| DimRegion | 34 | Country: region, subregion, market tier, currency, latitude and longitude |
