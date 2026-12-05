# Health-Insight: Healthcare Operations & Billing Analytics

**Digital Egypt Pioneers Initiative (DEPI) — Junior Data Analyst Track** | **Team 5**

An end-to-end Healthcare Business Intelligence solution unifying clinical operations, patient demographics, physician capacity, hospital infrastructure, and financial billing analytics across **2019–2026**.

This project transforms **79,966 raw hospital admission records** (\$2.08B in gross billing) alongside **43,745 physician** and **41,111 hospital** directory records into actionable executive intelligence through Power Query ETL pipelines, star-schema dimensional modeling, reusable DAX measures, and multi-platform interactive reporting across **Power BI (6 pages)**, **Tableau (5 dashboards)**, **Excel**, and **Python**.

---

## Project Architecture & Workflow

1. **Data Acquisition & Exploratory Profiling (SQL & Python):** Ingested raw admission logs (2019–2024 core baseline of 54,966 visits plus 25,000 extended 2024–2026 records) and external hospital/physician directories; generated initial distributions for medical conditions, length of stay by admission type, and top cities.
2. **Automated ETL Cleaning (Power Query):** Removed exact duplicate rows, standardized mixed-case patient names (`Proper Case` & `Trim`), replaced null patient entries, converted negative `Billing Amount` anomalies via `Number.Abs`, generated surrogate `Patient ID` keys, and merged physician/hospital attributes.
3. **Feature Engineering (DAX Calculated Columns):** Expanded the 15 raw attributes into **22 analytics-ready columns**, adding `Days_Spent_In_Hospital`, `Category_Time_Spent`, `Age_Category`, `Billing_Tier`, `Patient_Total_Visits`, `Patient_Type`, and `Stay_Type`.
4. **Star-Schema Modeling & DAX Engine:** Built a central `healthcare_dataset` fact table connected via 1-to-Many (`1:*`) relationships to conformed dimension tables (`Patients`, `Doctors`, `Hospitals`, `Date`) plus a disconnected `Associated Condition` table for patient comorbidity analysis.
5. **Multi-Platform BI Delivery:** Reconciled identical KPIs across a 6-page Power BI report, a 5-view Tableau suite, and a slicer-driven Excel executive dashboard.

---

## Executive Data Story: Key Findings & Operational Insights

Across all six Power BI analytical pages and reconciled BI tools, the data highlights four core operational and financial realities:

1. **High & Critical Billing Tiers Drive 75% of Revenue *(Financial Analysis)*:**
   Combined billing totals **\$2.08B** across **80K** admissions (**\$25.96K** average per case, **\$47.5K** per doctor, **\$104.34** per hospital bed, and **\$237.57M** billed YTD). **High (\$25K–\$40K)** (\$0.84B) and **Critical (\$40K+)** (\$0.71B) tiers generate **\$1.55B** (~75% of total revenue; 75.1% of the \$1.404B core baseline from just 51.1% of visits), with Critical-tier visits averaging **\$45,088**—more than 8× the Low-tier average (\$5,474).
2. **Balanced Five-Payer Distribution Eliminates Concentration Risk *(Financial & Executive Analysis)*:**
   Insurance volume and revenue are evenly distributed (~19.2%–20.8% each) across **Medicare** (5,189 core cases; \$283.0M), **Blue Cross** (5,055 cases; \$280.4M), **UnitedHealthcare** (4,993 cases; \$279.9M), **Cigna** (4,961 cases; \$284.4M), and **Aetna** (4,802 cases; \$276.5M), protecting the network against single-payer dependency.
3. **Heavy Long-Stay Inpatient Burden *(Operations & Admission Analysis)*:**
   Across the combined 80K dataset, emergency intake accounts for **33.52%** (**27K** cases) with an average length of stay of **15.33 days** (range: 1–30 days). In the core baseline (15.5 days avg stay; 32.9% emergency rate), **56.6% of all admissions (31,089 visits)** last **14 days or longer**—comprising **18,335 Extremely Long (21+ days)** and **12,754 Long (14–20 days)** stays—placing sustained pressure on inpatient bed turnover.
4. **High Repeat-Patient Volume & Chronic Comorbidity Overlap *(Patient Analysis)*:**
   Across the combined dataset, **46K unique patients** generate **80K visits** (**1.75 visits/patient**), with **54K repeat-patient cases (67.77%)** and an average patient age of **51.41 years**. Admissions distribute evenly across six chronic conditions—**Arthritis**, **Diabetes**, **Hypertension**, **Obesity**, **Cancer**, and **Asthma** (~9.1K–9.2K core cases each)—with **33.5% Abnormal** lab results and significant multi-condition overlap (e.g., **2,100** patients co-diagnosed with Diabetes & Hypertension; **2,090** with Arthritis & Diabetes).

---

## Dashboard Overview & Page-Level Architecture

The Power BI solution comprises a **Home** landing hub and **five analytical report pages** built on a unified dark-navy clinical interface with interactive cross-filtering and multi-field slicers:

### 1. Home (Executive Landing Hub)
- **Purpose:** Serve as the central navigation portal displaying top-level network KPIs (`Total_Billing`: **\$2.08B**, `Number_Of_Doctors`: **44K**, `Number_Of_Cases`: **80K**, `Number_Of_Hospitals`: **41K**) with one-click navigation buttons to all five analytical views.

### 2. Patient Analysis
- **Purpose:** Track patient demographics, repeat admission behavior, diagnostic test outcomes, and multi-condition comorbidity matrices.
- **Key Metrics & Visuals:**
  - **KPI Strip:** `Avg_Visits_Per_Patient` (**1.75**), `High_Acuity_Cases` (**9K**), `Avg_Patient_Age` (**51.41**), `Repeat_Patient_Cases` (**54K**), `Repeat_Patient_%` (**67.77%**), `Unique_Patients` (**46K**), `Long_Stay_Cases` (**46K**), and `Number_Of_Cases` (**80K**).
  - **Visual Suite:** Single-Visit vs. Repeat Patient breakdown, 100% stacked Age Cohort Mix by Condition (Elderly ~38%, Adult ~35–36%, Young Adult ~25%, Child <1%), Admission Type donut, Test Results distribution (`Abnormal`, `Normal`, `Inconclusive`), and a 6×6 **Medical Condition Co-Occurrence Matrix**.

### 3. Doctor Analysis
- **Purpose:** Evaluate physician caseloads, specialty distribution, seniority impact, and hospital staffing allocations.
- **Key Metrics & Visuals:**
  - **KPI Strip:** `Number_Of_Doctors` (**44K**), `Cases_Per_Doctor` (**1.83**), `Avg_Doctor_Experience` (**18.40 yrs**), `Senior_Doctor_Cases` (**49K**), and `Senior_Doctor_Case_%` (**61.28%**).
  - **Visual Suite:** Specialty donut across 8 clinical specialties (`Cardiology`, `Internal Medicine`, `Rheumatology`, `Emergency Medicine`, `General Practice`, `Oncology`, `Pulmonology`, `Endocrinology`), top-performing physicians leaderboard (`Number_Of_Cases by Doctor`), and physician headcount by hospital (`Count of Doctor by Hospital`).

### 4. Hospital Analysis
- **Purpose:** Monitor facility capacity, regional hospital distribution, bed availability by facility tier, and per-hospital case load.
- **Key Metrics & Visuals:**
  - **KPI Strip:** `Number Of Hospitals` (**41K**), `Cases Per Hospital` (**1.95**), `Average of Days Spent in Hospital` (**15.33**), and `Billing Per Bed` (**\$104.34**).
  - **Visual Suite:** Hospital count by top cities (Miami, San Diego, Minneapolis, Philadelphia, Phoenix), Total Beds by Facility Type across **19.90M total beds** (`Specialty Clinic`: 5.05M beds across 10,372 facilities; `Teaching Hospital`: 4.97M; `Regional Hospital`: 4.94M; `General Medical Center`: 4.94M), patient volume leaderboard by hospital, and Estimated Bed Occupancy by State (`PA`, `AZ`, `IL`, `MN`, `CA`).

### 5. Financial Analysis
- **Purpose:** Analyze revenue growth trends, billing tier concentration, geographic billing performance, and payer mix by condition.
- **Key Metrics & Visuals:**
  - **KPI Strip:** `Billing_YoY_%` (**13%**), `Avg_Billing_Per_Case` (**\$25.96K**), `Top Billing Tier` (**Critical (40K+)**), `Billing_Per_Doctor` (**\$47.5K**), `Billing_YTD` (**\$237.57M**), and `Billing_Per_Bed` (**\$104.34**).
  - **Visual Suite:** Annual `Total_Billing` & `Billing_YoY_%` trend (2019–2026), Revenue by `Billing_Tier` (`High`: \$0.84B, `Critical`: \$0.71B, `Moderate`: \$0.45B, `Low`: \$0.07B), top revenue-generating cities (`Philadelphia` \$147M, `Dallas` \$144M, `Minneapolis` \$143M), Payer Billing Share % matrix across conditions, and `Avg_Billing_Per_Case` vs. `Avg_Billing_Per_Day` by Admission Type.

### 6. Operations & Admission Analysis
- **Purpose:** Track emergency intake volume, stay-duration categories, and demographic admission patterns with interactive filtering.
- **Key Metrics & Visuals:**
  - **KPI Strip:** `Total Admissions` (**80K**), `Emergency Admissions` (**27K**), `Emergency Rate` (**33.52%**), `Maximum Stay` (**30 days**), and `Avg_Length_Of_Stay` (**15 days**).
  - **Interactive Slicers:** Date of Admission range slider, Hospital selector, Admission Type (`Elective`, `Emergency`, `Urgent`), and Medical Condition filter.
  - **Visual Suite:** Average Length of Stay by Medical Condition, Total Admissions by Admission Type & Gender, Admission Type donut, Case Volume by `Category_Time_Spent` (`Extremely long` 26K, `Long Period` 22K, `Moderate Period` 20K, `Small Period` 14K), and `Avg_Length_Of_Stay` by Admission Type.

---

## Consolidated Strategic Recommendations & Governance

| Priority Area | Actionable Initiative | Target Business Impact |
| :--- | :--- | :--- |
| **1. Accelerate 14+ Day Discharge Planning** | Deploy early discharge coordination and step-down care protocols targeting the **56.6%** Long (`14–20d`) and Extremely Long (`21+d`) inpatient stays. | Unlock inpatient bed capacity and reduce average length of stay below 15 days. |
| **2. Curb Repeat Admissions via Chronic Care Pathways** | Launch structured post-discharge follow-up and medication adherence programs for high-frequency **Diabetes**, **Arthritis**, and **Hypertension** cohorts. | Reduce the **43.9%** core (**67.77%** combined) repeat-patient readmission burden. |
| **3. Leverage Five-Payer Parity in Contract Renewals** | Utilize balanced ~20% volume and revenue shares (\$276.5M–\$284.4M per insurer) as negotiation leverage during reimbursement rate reviews. | Protect net revenue margins across High (`$25K–$40K`) and Critical (`$40K+`) acuity tiers. |
| **4. Enforce Source Data Controls & Privacy** | Block negative billing entries and enforce date/name validation at intake, audit cross-BI KPIs monthly, and mask patient PII behind surrogate `Patient ID` keys. | Eliminate ETL rework and maintain HIPAA-aligned role-based access control. |

---

## Data Modeling & Star Schema Architecture

The semantic model implements a clean **Star Schema** centered on `healthcare_dataset` connected via One-to-Many (`1:*`) single-direction relationships to four conformed dimension tables, plus a disconnected table for comorbidity set intersection:

### Fact & Dimension Tables
| Table Name | Role | Grain & Key Attributes |
| :--- | :--- | :--- |
| `healthcare_dataset` | **Fact Table** | One row per admission (`79,966` total rows); stores `Billing Amount`, `Room Number`, `Days_Spent_In_Hospital`, `Admission Type`, `Test Results`, `Medication`, and 7 derived analytical columns. |
| `Patients` | **Dimension** | Unique patient records keyed by surrogate `Patient ID` linked to standardized `Patient Name`. |
| `Doctors` | **Dimension** | Unique physicians (`43,745` directory) keyed by `Doctor ID` / `Doctor`, enriched with `Specialty`, `Department`, and `Years_of_Experience`. |
| `Hospitals` | **Dimension** | Healthcare facilities (`41,111` directory) with `City`, `State`, `Facility_Type`, and `Total_Beds`. |
| `Date` | **Dimension** | Dynamic calendar table (`Year`, `Quarter`, `Month`, `YearMonth`, `DayOfWeek`, `Is_Weekend`) with active relationship to `Date of Admission` and inactive relationship to `Discharge Date`. |
| `Associated Condition` | **Disconnected Table** | Distinct `Medical Condition` values powering `INTERSECT()` DAX logic for multi-condition comorbidity analysis. |

### Model Structure Diagram
```text
                    ┌───────────────────┐
                    │     Hospitals     │
                    └─────────┬─────────┘
                              │ 1
                              │
                              │ *
┌──────────────┐   1      *   ▼   *      1   ┌──────────────┐
│   Doctors    ├────────► healthcare ◄───────┤   Patients   │
└──────────────┘          _dataset           └──────────────┘
                              ▲
                              │ *
                       ┌──────┴──────┐
                       │ 1 (Active)  │ 1 (Inactive)
                    ┌──┴─────────────┴──┐
                    │       Date        │
                    └───────────────────┘
```
*(Plus disconnected `Associated Condition` table for DAX `INTERSECT` comorbidity matrix)*

### Key DAX Measures
```dax
Number_Of_Cases = COUNT(healthcare_dataset[Patient Name])

Total_Billing = SUM(healthcare_dataset[Billing Amount])

Avg_Billing_Per_Case = DIVIDE([Total_Billing], [Number_Of_Cases])

Avg_Length_Of_Stay = AVERAGE(healthcare_dataset[Days_Spent_In_Hospital])

Emergency_Cases = CALCULATE([Number_Of_Cases], healthcare_dataset[Admission Type] = "Emergency")

Long_Stay_Cases = CALCULATE(
    [Number_Of_Cases],
    healthcare_dataset[Category_Time_Spent] IN {"Long Period", "Extermely long"}
)

Cases_YoY_% = DIVIDE([Number_Of_Cases] - [Cases_Prev_Year], [Cases_Prev_Year])
```

---

## Tools & Technologies

- **Microsoft Power BI & Power Query (M):** Automated ETL data cleansing, duplicate/null resolution, directory merging, star-schema data modeling, and 6-page interactive reporting.
- **DAX (Data Analysis Expressions):** Calculated columns (`Age_Category`, `Billing_Tier`, `Category_Time_Spent`, `Patient_Type`, `Stay_Type`) and dynamic time-intelligence, YoY, and comorbidity `INTERSECT` measures.
- **Tableau Desktop:** 5-view supplementary analytical suite covering Insurance, Lab Outcomes, Stay Duration, Conditions, and Medications.
- **Microsoft Excel:** PivotTable-driven executive operations & billing dashboard featuring 7 live interactive slicers.
- **SQL & Python (`pandas`, `matplotlib`):** Initial data retrieval, schema profiling, and exploratory statistical visualizations.

---

## Repository Structure

```text
Health_Insight/
│
├── README.md
├── Health-Insight presentation-1.pptx
├── Health Insight - Project Documentation.pdf
│
├── Dashboards/
│   ├── Health_Insight.pbix
│   ├── Health_Insight.twbx
│   └── Health_Insight_Dashboard.xlsx
│
├── Data & Scripts/
│   ├── healthcare_dataset_cleaned.csv
│   └── eda_charts.py
│
└── Images/
    ├── Home.png
    ├── Patient Analysis.png
    ├── Doctor Analysis.png
    ├── Hospital Analysis.png
    ├── Financial Analysis.png
    └── Operations & Admission Analysis.png
```

---

## Dashboard Preview

### Home (Landing Hub)
Central executive navigation hub highlighting combined gross billing (**$2.08B**), physicians (**44K**), admissions (**80K**), and hospitals (**41K**).
![Home](images/Home.png)

### Patient Analysis
Tracks repeat admission rates (**67.77%**), age cohort distributions across chronic diseases, lab test outcomes, and the 6×6 condition co-occurrence matrix.
![Patient Analysis](images/Patient%20Analysis.png)

### Doctor Analysis
Evaluates physician caseloads (**1.83** cases/doctor), specialty mix, senior physician share (**61.28%**), and staffing distribution across hospitals.
![Doctor Analysis](images/Doctor%20Analysis.png)

### Hospital Analysis
Monitors facility distribution across cities, total bed capacity (**19.90M** beds) by facility tier, billing per bed (**$104.34**), and state-level occupancy.
![Hospital Analysis](images/Hospital%20Analysis.png)

### Financial Analysis
Displays YoY billing trends (**+13%**), revenue concentration across High/Critical billing tiers, top billing cities, and payer share by condition.
![Financial Analysis](images/Financial%20Analysis.png)

### Operations & Admission Analysis
Provides interactive slicers for date, hospital, admission type, and condition alongside emergency intake rate (**33.52%**) and stay-duration breakdowns.
![Operations & Admission Analysis](images/Operations%20&%20Admission%20Analysis.png)

---

## Team Contributions (DEPI — Team 5) and instructor name

- **Bahy Safwat (Team Leader):** Power BI data cleaning, DAX measures, dashbord development, project documentation, and team coordination.
- **Peter Amgad:** Power BI, Data Cleaning, DAX measures  dashboard development and executive presentation design.
- **Marco Maged:** Power BI visual design, Data Cleaning , DAX measures, dashbord development and executive presentation design.
- **Maria Samuel:** Tableau 5-dashboard suite development ,dashbord development in power bi and visual reconciliation in power bi
- **Mohamed Waleed:** Data retrieval, SQL querying, and Python exploratory analysis.
- **Evena Alfy:** Excel PivotTables, and executive Excel dashboard.
- instructor : Adham Osama


## importank links
- documentation
https://drive.google.com/file/d/13K23CmCjMb8uWMrAf6pGRuCjm17KvGsY/view?usp=drivesdk
- presentation and video
https://drive.google.com/drive/folders/1MNc7IiTO4wSAdc5BzDSL8NbzqzOTQodY

````[cite: 1, 2, 6, 7, 8, 9, 10, 11]
