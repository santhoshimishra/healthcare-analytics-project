# 🏥 Healthcare Analytics Dashboard

> End-to-End Healthcare Business Intelligence & Analytics Project using Excel, PostgreSQL, and Power BI

---

## Project Overview

The Healthcare Analytics Dashboard is an end-to-end Business Intelligence project designed to analyze hospital operations, patient admissions, departmental performance, doctor workload, and financial performance.

The project transforms healthcare data into actionable insights through SQL analysis and interactive Power BI dashboards, enabling healthcare stakeholders to monitor key performance indicators (KPIs), improve operational efficiency, optimize resource allocation, and support data-driven decision-making.

---

## Project Objectives

- Analyze patient admission trends and hospital performance.
- Monitor departmental utilization and operational efficiency.
- Evaluate doctor workload distribution.
- Identify high-performing and revenue-generating departments.
- Track financial and operational KPIs.
- Develop executive-level dashboards for decision support.

---

## Business Problem Statement

Healthcare organizations generate large volumes of patient, operational, and financial data every day. Without a centralized analytics solution, decision-makers often struggle to:

- Monitor department performance effectively.
- Track patient admission patterns.
- Understand resource utilization.
- Identify revenue drivers.
- Make informed strategic decisions.

This project addresses these challenges by providing a centralized analytics solution that delivers actionable insights into hospital operations, departmental efficiency, and financial performance.

---

## Dataset Information

The project follows a **Star Schema Data Model** consisting of one fact table and four dimension tables.

### Dataset Summary

| Table | Description | Records |
|---------|-------------|---------:|
| Admissions | Patient admission transactions | 3,000 |
| Patients | Patient demographic information | 500 |
| Doctors | Doctor information | 50 |
| Departments | Hospital departments | 8 |
| Date Table | Calendar dimension | 365 |

### Data Model

#### Fact Table
- Admissions

#### Dimension Tables
- Patients
- Doctors
- Departments
- Date Table

### Relationships

| Relationship | Cardinality |
|-------------|-------------|
| Departments → Admissions | 1:M |
| Departments → Doctors | 1:M |
| Doctors → Admissions | 1:M |
| Patients → Admissions | 1:M |
| Date Table → Admissions | 1:M |

---

## Tools & Technologies Used

| Category | Tools |
|-----------|---------|
| Data Preparation | Microsoft Excel |
| Database | PostgreSQL |
| Querying | SQL |
| Data Modeling | Power BI |
| Data Visualization | Power BI |
| Business Intelligence | Power BI |
| Measures & KPIs | DAX |

---

## Project Workflow / Methodology

### 1. Data Preparation

- Imported CSV datasets.
- Validated records and data quality.
- Verified relationships between tables.
- Standardized data formats.

### 2. SQL Analysis

Performed:

- KPI Analysis
- Department Performance Analysis
- Doctor Workload Analysis
- Disease Trend Analysis
- Financial Performance Analysis

### 3. Power BI Development

- Built Star Schema Data Model.
- Created DAX measures and KPIs.
- Designed interactive dashboards.
- Added slicers and filters for user-driven analysis.
- Developed executive-level reporting views.

---

## Data Cleaning & Preprocessing

The following preprocessing activities were performed before dashboard development:

- Data validation and inspection.
- Duplicate record checks.
- Relationship verification.
- Data type standardization.
- Missing value assessment.
- Consistency checks across datasets.

---

## Exploratory Data Analysis (EDA)

The exploratory analysis focused on:

- Patient admission trends.
- Department-wise performance.
- Doctor workload distribution.
- Disease prevalence patterns.
- Revenue contribution analysis.
- Room utilization analysis.
- Payment method performance.

---

## Key Visualizations

### Executive Dashboard

![Executive Dashboard](screenshots/executive_dashboard.png)

**KPIs**

- Total Patients
- Total Admissions
- Total Revenue
- Average Length of Stay

**Visualizations**

- Monthly Admission Trend
- Admission Type Distribution
- Admissions by Department
- Top Doctors by Workload

---

### Department Analytics Dashboard

![Department Dashboard](screenshots/department_dashboard.png)

**KPIs**

- Average Treatment Cost
- Top Disease Cases
- Total Departments

**Visualizations**

- Revenue by Department
- Room Type Analysis
- Top Diseases
- Department Utilization

---

### Financial Analytics Dashboard

![Financial Dashboard](screenshots/financial_dashboard.png)

**KPIs**

- Total Revenue
- Average Treatment Cost
- Highest Revenue Department

**Visualizations**

- Revenue by Payment Method
- Monthly Revenue Trend
- Average Cost by Room Type
- Revenue by Department

---

### Data Model

![Data Model](screenshots/data_model.png)

---

## Key Findings

| Finding | Business Impact |
|----------|----------------|
| Hospital recorded over 10K admissions | Indicates significant patient volume and operational scale |
| Average patient stay was approximately 8 days | Supports capacity and resource planning |
| Cardiology and Neurology handled the highest patient volumes | Highlights high-demand departments |
| Oncology generated the highest departmental revenue | Identifies key revenue driver |
| General rooms accounted for the largest occupancy share | Indicates room utilization patterns |
| Cancer and Pregnancy Care were among the most common disease categories | Supports healthcare planning initiatives |
| Revenue remained stable throughout the year | Demonstrates financial consistency |
| Multiple payment methods contributed evenly | Reduces dependency on a single payment channel |

---

## Business Insights

### Operational Insights

- Cardiology and Neurology managed the highest patient volumes.
- Admission levels remained consistent throughout the year.
- Doctor workload varied across departments, highlighting resource planning opportunities.

### Financial Insights

- Oncology emerged as the highest revenue-generating department.
- Revenue performance remained stable with periodic peaks.
- Payment methods contributed evenly to overall revenue.

### Resource Utilization Insights

- General rooms accounted for the largest share of occupancy.
- Resource optimization opportunities exist in high-demand departments.

---

## Business Recommendations

| Recommendation | Expected Benefit |
|----------------|------------------|
| Increase staffing in high-demand departments | Improve patient care and reduce workload pressure |
| Monitor doctor workload regularly | Improve workforce efficiency |
| Optimize room allocation strategies | Increase resource utilization |
| Expand services in high-revenue departments | Improve financial performance |
| Launch preventive care initiatives for common diseases | Reduce long-term healthcare burden |
| Improve capacity planning using admission trends | Enhance operational readiness |

---

## Key Metrics

| KPI | Value |
|------|--------|
| Total Admissions | 10K+ |
| Departments Analyzed | 8 |
| Doctors Analyzed | 50 |
| Patients Analyzed | 500 |
| Average Length of Stay | ~8 Days |
| Date Coverage | 365 Days |
| Dashboards Developed | 3 |
| Fact Records | 3,000 |

---

## Skills Demonstrated

### Technical Skills

- SQL
- PostgreSQL
- Power BI
- DAX
- Microsoft Excel
- Data Modeling

### Analytics Skills

- KPI Development
- Healthcare Analytics
- Trend Analysis
- Financial Analysis
- Department Performance Analysis
- Resource Utilization Analysis

### Business Intelligence Skills

- Dashboard Design
- Interactive Reporting
- Data Storytelling
- Executive Reporting
- Decision Support Analytics

---

## Project Structure

```text
Project-2-Healthcare-Analytics
│
├── README.md
│
├── datasets
│   ├── admissions.csv
│   ├── date_table.csv
│   ├── departments.csv
│   ├── doctors.csv
│   └── patients.csv
│
├── documentation
│   └── healthcare-analytics-doc.pdf
│
├── powerbi
│   └── Healthcare_Dashboard.pbix
│
├── screenshots
│   ├── data_model.png
│   ├── department_dashboard.png
│   ├── executive_dashboard.png
│   └── financial_dashboard.png
│
└── sql
    ├── analysis_queries.sql
    └── create_tables.sql
```

---

## Conclusion

The Healthcare Analytics Dashboard provides a centralized view of hospital operations, patient management, departmental performance, and financial metrics.

By combining SQL analysis with interactive Power BI dashboards, the project enables healthcare stakeholders to identify trends, optimize resources, improve operational efficiency, and make informed business decisions.

This project demonstrates practical expertise in healthcare analytics, business intelligence, data modeling, SQL analysis, dashboard development, and data-driven decision-making.

---

## Author

### Author Information

**Santhoshi Mishra**

Aspiring Data Analyst | PostgreSQL | SQL | Power BI | Excel

🔗 GitHub: [Santhoshi Mishra](https://github.com/santhoshimishra)

🔗 LinkedIn: [Santhoshi Mishra](https://www.linkedin.com/in/santhoshimishra)
