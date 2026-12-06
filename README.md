# Harborview Realty Group: Property Sales Performance Analysis

An analysis of property sales for a real estate agency. Data was cleaned in **SQL**, and the KPIs and dashboard were built in **Tableau**.

**[View the interactive Tableau dashboard](https://public.tableau.com/app/profile/aruya.promise/viz/Herborview_Realty_GroupProperty_sales_performance/Dashboard1?publish=yes)**

![Harborview dashboard](Dashboard/Harborview_dashboard_overview.jpeg)

## Problem Statement

Harborview Realty Group had years of sales records but no clear picture of what they showed. Leadership could not say which cities or property types sold well, which sat unsold for long, or whether some agents or listing channels performed better. This project summarizes past performance across three KPIs: **total properties sold**, **average sale price**, and **average days on market**.

## About the Data

The dataset covers every property the agency sold across six US cities (Seattle, San Diego, Denver, Portland, Austin, Tampa). Each record includes the city, neighbourhood, property type, bedrooms, listing price, sale price, days on market, listing source, agent, and sale date. Both the original and the cleaned versions are in the [`Dataset`](Dataset) folder.

**Cleaning highlights**
- **Missing values:** handled in neighbourhood, bedrooms, agent, and listing source by labelling them "Not Specified", so those records stayed in the analysis.
- **Mixed date formats:** the sale dates mixed DD/MM/YYYY and MM/DD/YYYY, so a date like 05/06/2024 could be read two ways. Dates with a first number above 12 (a day) or a second number above 12 (a month-first date) were read directly, which settled 4,310 rows. The other 690 ambiguous dates were checked against days on market and neighbouring listing dates, and every one resolved to a single valid reading.

The full cleaning script is in the [`SQL Script`](SQL%20Script) folder.

## Tools

- **SQL** for data cleaning
- **Tableau** for calculating the KPIs and building the dashboard
- **Word and PowerPoint** for the business reports

## Key Findings

- **Volume:** 2,379 sales in 2023 and 2,621 in 2024 (up 10.2%). Seattle and San Diego made up 42.28% of sales, and detached houses led with 42.62%.
- **Seasonality:** May to July produced 35% of all sales. January, February, and December were weakest.
- **Price:** Average sale price was $626,506. San Diego was highest ($830,791) and Tampa lowest ($402,196).
- **Sale vs. listing price:** Properties sold below listing price everywhere. The gap was widest in Tampa (-3.61%) and smallest in Seattle (-0.14%).
- **Speed:** Properties took 35 days to sell on average. Seattle averaged about 26 days and Tampa about 61 days.
- **Channels:** Referrals (25.6 days) and open houses (27.8 days) sold fastest. Print advertising was slowest (58.0 days).

## Some Recommendations

1. **Learn from Seattle and San Diego.** They lead on volume, price, and speed. Apply their pricing and marketing practices to Tampa, Denver, and Portland. *Expected result: more balanced sales across cities.*
2. **Prepare for the May to July peak.** Increase listings and marketing beforehand, and run promotions in slower months. *Expected result: enough stock at peak and more sales in slow months.*
3. **Use more referrals and open houses.** They sold fastest (25.6 and 27.8 days). *Expected result: shorter time on market.*
4. **Review long-unsold properties.** Check anything unsold after 60 to 90 days, especially Tampa apartments, for price changes. *Expected result: faster sales and smaller gaps from listing price.*
5. **Share what top agents do.** Pass the practices of the fastest-selling agents to the rest of the team. *Expected result: more consistent agent performance.*

## Repository Contents

```
harborview-property-sales-analysis/
├── README.md
├── LICENSE
├── Business Brief Property Sales Performance at Harborview Realty Group.pdf
├── Dashboard/      Tableau workbook
├── Dataset/        original and cleaned datasets
├── Images/         dashboard screenshot
├── Report/         business reports (Word, PowerPoint)
└── SQL Script/     data cleaning script
```

**Author:** Aruya Promise
