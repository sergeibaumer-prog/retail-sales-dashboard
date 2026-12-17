# Retail sales dashboard · FY2025

**Online orders averaged €162.06, compared with €154.61 in stores and €144.56 in wholesale.** Online accounted for 51.61% of orders and 53.36% of net revenue. Both order volume and basket size contributed to its lead.

[View the illustrated report on LinkedIn](https://www.linkedin.com/in/sergei-baumer/overlay/1797457517165/single-media-viewer/?profileId=ACoAAG1s8l4Bg2jgF6TG2A76c8Npv_za7BuSa4c) · [Download the synthetic orders](Orders_Valid_2025.csv)

## Channel comparison

| Channel | Orders | Net revenue | Average order | Gross margin |
| --- | ---: | ---: | ---: | ---: |
| Online | 128 | €20,743.92 | €162.06 | 48.74% |
| Retail | 78 | €12,059.90 | €154.61 | 49.57% |
| Wholesale | 42 | €6,071.44 | €144.56 | 49.13% |
| **Total** | **248** | **€38,875.25** | **€156.76** | **49.06%** |

Retail had the highest gross margin. The data covers product costs only, so comparing channel profitability would also require fulfilment, payment and return costs.

## Rebuild in Power BI Desktop

1. Download `Orders_Valid_2025.csv`. It contains one row per order and 1,267 units across 12 months. Keep the 15 excluded records in a [separate exception log](Orders_Rejected_2025.csv).
2. In Power Query, create a text parameter called `OrdersPath` with the full path to the downloaded CSV. Create a blank query named `Orders` and paste [the M query](Orders.m) into Advanced Editor. Apply the changes.
3. Add each [DAX measure](Measures.dax) separately. Format monetary values as EUR and margins and shares as percentages.
4. Put Channel on the rows of a matrix and add Valid Orders, Net Revenue, Average Order Value and Gross Margin %. Plot Net Revenue by Order Month and use Region as a slicer.

## Reconciliation

Gross sales of €40,512.60 less discounts of €1,637.35 give €38,875.25 in net revenue. Subtracting €19,804.20 in product costs leaves **€19,071.05 gross profit**. The report divides total profit by total revenue within each filter context. It keeps fractional cents until the final display, so rounded channel figures can differ from the total by one cent.

The exception log records six invalid quantities, five duplicate IDs and four missing regions. All figures come from a synthetic dataset for an independent portfolio project.
