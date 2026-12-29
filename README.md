# DAY 08 – AZURE DATA ENGINEERING HACKATHON

## Enterprise Lakehouse, Incremental Integration & Historical Analytics Challenge

### CareBridge Healthcare Analytics Lakehouse

## Project Overview

CareBridge is a cloud-based healthcare data engineering project developed using Microsoft Azure, Azure Databricks, PySpark and Delta Lake.

The project transforms raw healthcare datasets into clean, structured and analytics-ready data using the Bronze, Silver and Gold Medallion Architecture.

The solution demonstrates cloud data ingestion, data transformation, data quality validation, lakehouse management and healthcare business intelligence.

## Project Objectives

- Build a cloud-based enterprise data lakehouse.
- Implement Bronze, Silver and Gold architecture.
- Process healthcare data using PySpark.
- Perform data cleaning and validation.
- Identify duplicate and invalid records.
- Implement quarantine and record reconciliation.
- Generate business-ready analytical tables.
- Develop an interactive healthcare analytics dashboard.

## Project Architecture

```mermaid
flowchart TD
    A[Healthcare Source Datasets] --> B[Azure Data Lake Storage Gen2]
    B --> C[Bronze Layer - Raw Data]
    C --> D[Silver Layer - Cleaned Data]
    D --> E[Gold Layer - Business Analytics]
    D --> F[Quarantine Layer]
    E --> G[Databricks SQL Warehouse]
    G --> H[Healthcare Analytics Dashboard]
```

## Technologies Used

| Technology | Purpose |
|---|---|
| Microsoft Azure | Cloud infrastructure |
| Azure Data Lake Storage Gen2 | Data storage |
| Azure Databricks | Data processing |
| Apache Spark | Distributed computing |
| PySpark | Data transformation |
| Delta Lake | Lakehouse table management |
| Unity Catalog | Data governance |
| Databricks SQL | Business analytics |
| Git and GitHub | Version control and collaboration |

## Source Datasets

| Dataset | Records |
|---|---:|
| Patients | 500 |
| Clinics | 20 |
| Appointments | 2,000 |
| Total Records | 2,520 |

All datasets contain synthetic healthcare information created for this hackathon.

## Medallion Architecture

### Bronze Layer – Raw Data Ingestion

- Load raw CSV datasets from Azure Data Lake Storage.
- Preserve original source records.
- Add ingestion metadata.
- Store data in Delta tables.

### Silver Layer – Data Cleaning and Transformation

- Identify duplicate records.
- Handle missing and invalid values.
- Standardize data types and formats.
- Validate patient and clinic references.
- Perform data quality checks.
- Separate rejected records into quarantine tables.
- Perform data reconciliation.

### Gold Layer – Business Analytics

- Integrate validated healthcare datasets.
- Calculate business KPIs.
- Generate clinic-wise performance metrics.
- Analyze monthly appointment trends.
- Perform specialization and city-wise analysis.
- Create business-ready Delta tables.

## Gold Layer Tables

| Table Name | Description |
|---|---|
| healthcare_kpis | Overall healthcare KPIs |
| clinic_performance | Clinic-wise performance |
| monthly_trends | Monthly healthcare trends |
| specialization_analysis | Specialization-wise analysis |
| city_analysis | City-wise appointment analysis |
| status_analysis | Appointment status analysis |

## Data Quality Results

| Metric | Result |
|---|---:|
| Raw Records Processed | 2,520 |
| Validated Records | 2,520 |
| Rejected Records | 0 |
| Gold Analytical Tables | 6 |

## Healthcare Analytics Dashboard

The dashboard was developed using Databricks SQL and includes KPI cards and interactive visualizations.

### Key Performance Indicators

| KPI | Value |
|---|---:|
| Total Appointments | 2,000 |
| Registered Patients | 500 |
| Unique Patients with Appointments | 487 |
| Total Clinics | 20 |
| Completed Appointments | 833 |
| Cancelled Appointments | 401 |
| No-Show Appointments | 384 |
| Scheduled Appointments | 382 |

### Dashboard Visualizations

- Appointment status distribution
- Monthly appointment trends
- Estimated consultation fee trends
- Clinic-wise performance
- Specialization-wise analysis
- City-wise appointment distribution

## Challenges Faced

- Azure resource deployment restrictions.
- Azure storage connectivity issues.
- Databricks external location configuration.
- Delta table creation errors.
- Data type conversion and validation.
- Dashboard configuration.

## Solutions Implemented

- Configured supported Azure deployment regions.
- Established secure storage connectivity using managed identity.
- Configured Unity Catalog and external locations.
- Implemented PySpark-based data transformation.
- Used managed Delta tables to resolve storage path conflicts.
- Verified data quality through record reconciliation.

## Execution Steps

1. Create an Azure Storage Account with hierarchical namespace enabled.
2. Create an Azure Databricks workspace.
3. Configure Unity Catalog and storage connectivity.
4. Upload the healthcare CSV datasets.
5. Execute the Mission C setup notebook.
6. Execute the Bronze ingestion notebook.
7. Execute the Silver transformation notebook.
8. Execute the Gold analytics notebook.
9. Validate record counts.
10. Create the Databricks SQL dashboard.

## Future Enhancements

- Incremental ingestion using Delta MERGE.
- Change Data Capture (CDC).
- Historical data tracking.
- Slowly Changing Dimensions.
- Automated schema drift detection and recovery.
- Advanced data quality monitoring.
- Spark performance optimization.
- Automated pipeline orchestration.

These enhancements require further implementation or validation beyond the demonstrated batch pipeline.

## Team Members

| Name | Department |
|---|---|
| Kannaiahgari Tharun | CSE-IOT |
| Gorlamandala Nanda Sai | CSE-AIML |
| Mareddy Sainath Reddy | CSE-AIML |
| Pavan Yadav C | CSE-CSBS |

## Conclusion

The CareBridge Healthcare Analytics Lakehouse demonstrates an end-to-end cloud data engineering solution using Microsoft Azure and Databricks.

The implemented batch pipeline successfully processes 2,520 synthetic healthcare records through Bronze, Silver and Gold layers, performs data quality validation and generates analytical tables for business decision-making.

This project demonstrates practical knowledge of cloud computing, distributed data processing, data governance, Delta Lake and business intelligence.

---

**Developed for HCLTech – Day 08 Azure Data Engineering Hackathon**
