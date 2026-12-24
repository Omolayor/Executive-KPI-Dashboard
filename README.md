# Executive KPI Dashboard: Nexoria Group

### 🥈 1st Runner-up: ZoomCharts 4U Report Challenge (April 2026)

![Power BI](https://img.shields.io/badge/Power%20BI-Desktop-F2C811?logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-175%20measures%20documented-B0306B)
![ZoomCharts](https://img.shields.io/badge/ZoomCharts-Drill%20Down%20PRO-E2007A)
![Award](https://img.shields.io/badge/Award-1st%20Runner--up-2E4A9E)

**[▶ View the interactive Power BI dashboard](https://app.powerbi.com/view?r=eyJrIjoiNTM1NGIxY2YtZGI5OS00YzhhLWFmNGYtMzM1ZTgzNmQwYjliIiwidCI6IjQ2NTRiNmYxLTBlNDctNDU3OS1hOGExLTAyZmU5ZDk0M2M3YiIsImMiOjl9)** · **[💼 LinkedIn](https://www.linkedin.com/in/akindele-omolayo-ab638222b)**

A four-page executive KPI report for **Nexoria Group**, a fictional company with three divisions (Technology, Operations, Commercial) selling in three regions (AMER, EMEA, APAC). It compares actuals with budget and the prior year, and lets leaders drill from division to business unit to product line, and from region to country.

| Page | Question it answers |
|---|---|
| **Overview** | Are revenue, EBITDA and margin on track, and which business units and regions explain the result? |
| **Performance** | Are delivery, cycle time and uptime holding up, and where do operational gaps hurt growth and margin? |
| **Drivers** | Which product lines, regions and countries are winning or losing against budget? |
| **Efficiency** | Is headcount growth turning into customers and revenue per head? |

![Overview page](screenshots/01_overview.png)

---

## Contents

[Award](#award-and-recognition) · [Business problem](#business-problem) · [Dataset](#dataset) · [Data model](#data-model-and-preparation) · [Methodology](#analytical-methodology) · [Pages](#dashboard-pages) · [Key figures](#key-figures) · [Tools](#tools-and-technologies) · [Structure](#repository-structure) · [Author](#author)

---

## Award and recognition

<img src="screenshots/award_certificate_4U_Apr2026.png" alt="Certificate: 1st runner-up, ZoomCharts 4U Report Challenge, April 2026" width="460" align="right">

* **Result:** **1st runner-up** in the ZoomCharts 4U Report Challenge, April 2026 (*Executive KPI Report*).
* **Certificate wording:** *"In recognition of being the 1st runner-up in the ZoomCharts 4U Report Challenge, showcasing excellent Power BI expertise."*
* **Organiser:** [ZoomCharts](https://zoomcharts.com).

<br clear="right">

## Business problem

Executives need one place to see whether the business is on plan. They also need to see **why** it is on or off plan:

* **Financial results:** revenue, EBITDA and margin against budget and the prior year.
* **Operations:** on-time delivery, cycle time and system uptime, which feed into growth and margin.
* **People and customers:** headcount, active customers and net customer adds, which show whether growth is efficient.

The report links these, so a leader can start from a headline number and drill to the business unit, product line or country behind it.

## Dataset

The data is the challenge's synthetic Nexoria Group dataset. It is **not redistributed here**; see [`data/README.md`](data/README.md).

| Item | Value |
|---|---|
| Monthly KPI fact | 440,640 rows: 24 months × 18 product lines × 34 countries × 3 scenarios × 10 KPIs |
| Period | April 2024 – March 2026 (fiscal year starts in April) |
| Scenarios | Actual, Budget, Forecast |
| KPIs | Revenue, EBITDA, Gross Margin %, Headcount, Active Customers, Net Customer Adds, On-time Delivery %, System Uptime %, Support Tickets, Cycle Time (days) |
| Organisation | 3 divisions → 6 business units → 18 product lines, each with an executive owner (CTO, COO, CRO) |
| Geography | 3 regions, 34 countries, 3 market tiers (Core, Growth, Emerging) |
| Integrity (author's check) | No missing values, no duplicate keys, no orphan keys in any dimension |

## Data model and preparation

* **Star schema:**
  * one long-format fact table, `FactKPI_Monthly` (month × product line × country × scenario × KPI);
  * four dimensions: date, KPI, organisation and region;
  * four one-to-many relationships.
* **Measure tables:** `Revenue Measures` and `Calculated Measures` hold the DAX.
* **Field parameters** let visuals switch between cycle time, on-time delivery and uptime, and between margin and cycle-time variance.
* **Currency tables:** a EUR/USD toggle and a scenario selector.
* **Power Query:** types every column explicitly; see [`power-query/queries.pq`](power-query/queries.pq).

Details: [`documentation/data_dictionary.md`](documentation/data_dictionary.md).

## Analytical methodology

The model holds 490 measures. The **175** that the report uses (directly, through field parameters, or as dependencies) are in [`dax/measures.dax`](dax/measures.dax).

* **Scenario comparison:** each KPI is split into Actual, Budget and Forecast measures by filtering the long fact table on KPI and scenario.
* **Year to date:** YTD measures sum the calendar year up to the latest selected month. At March 2026 that is January–March 2026.
* **Variance:** every headline card shows the change against the prior year and against budget, in value and in per cent. Margin changes are shown in percentage points and basis points.
* **Currency:** values are stored in USD. The EUR view converts them at a fixed illustrative rate of 0.92, set in the model.
* **Categories:** cycle time is grouped as Faster, On Target or Slower; margin as Improving, Stable or Declining. These feed colour rules and slicers.
* **Navigation:**
  * ZoomCharts drill-downs (year → quarter → month, division → business unit → product line, region → subregion → country);
  * field-parameter toggles, bar/map and region/business toggles;
  * a slicer panel, a page navigator, a reset button and info tooltips.

## Dashboard pages

| | |
|---|---|
| **1. Overview**<br>Revenue, EBITDA and margin cards with YoY and budget variance; profitability trend; revenue by location; revenue variance by business unit; revenue contribution by region. | ![](screenshots/01_overview.png) |
| **2. Performance**<br>Cycle time, on-time delivery and net customer adds; system reliability by division; top drivers of operational performance; OTD and cycle-time impact by business unit; efficiency-vs-growth quadrant; margin vs budget by division. | ![](screenshots/02_performance.png) |
| **3. Drivers**<br>Margin trend; regional breakdown by country (margin bps, revenue %, cycle time vs budget); bottom five product-line revenue gaps; revenue variance by region; business-unit performance and actions. | ![](screenshots/03_drivers.png) |
| **4. Efficiency**<br>Active customers, net customer adds and headcount; customers and headcount by product line; revenue per head by executive owner; customers per head vs headcount; revenue mix by region and market tier; division performance table. | ![](screenshots/04_efficiency.png) |

## Key figures

These figures are for year to date at March 2026 (January–March 2026), in EUR at the report's 0.92 rate. They were checked against the raw challenge data, and they describe that synthetic data, not a real company.

| Measure | Value |
|---|---|
| Revenue | €2.69bn: +14.8% YoY (+€347.0M), +1.6% vs budget (+€42.4M) |
| EBITDA | €654.58M |
| Commercial division vs budget | −€85M (Sales −€49.9M, Marketing −€35.1M) |
| Revenue vs budget by region | AMER +€115.5M, EMEA +€57.7M, APAC −€130.9M |
| Headcount (March 2026) | 53,775 |
| Active customers (March 2026) | 187,015 |
| Net customer adds (YTD) | 19,643 |

## Tools and technologies

* **Power BI Desktop:** Power Query (M), DAX, star-schema modelling, field parameters.
* **ZoomCharts Drill Down PRO visuals:** Advanced Waterfall, Combo Bar PRO, Timeline PRO, Scatter PRO, Facet.
* **Native visuals:** new card visual, matrix, advanced slicer, bookmark navigator and buttons.

## Repository structure

```
├── README.md
├── dashboard/README.md                     How to open the report and connect the data
├── data/README.md                          Dataset description (data not redistributed)
├── dax/
│   ├── measures.dax                        The 175 measures the report uses
│   └── calculated_tables_and_columns.dax   Field parameters, currency and category tables
├── power-query/queries.pq                  All Power Query (M) queries
├── documentation/data_dictionary.md        Tables, columns, types, relationships
└── screenshots/                            All four report pages and the award certificate
```

## Author

**Akindele (Victor) Omolayo** · Applied Statistics, Data Science and Power BI · [LinkedIn](https://www.linkedin.com/in/akindele-omolayo-ab638222b) · [GitHub](https://github.com/Omolayor)
