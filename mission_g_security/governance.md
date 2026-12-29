# Mission G – Security, Privacy and Governance

## 1. Identity Management
In a real Azure deployment, Microsoft Entra ID manages user identities and authentication.

## 2. Role-Based Access Control
Three separate database roles are defined:
- **ingestion_role:** Responsible for loading source data.
- **transformation_role:** Responsible for transforming and processing data.
- **analytics_readonly_role:** Responsible for reading approved reporting views.

## 3. Data Privacy
- Patient names and dates of birth are sensitive attributes.
- Analytics users receive access to a reporting view that excludes these attributes.
- Synthetic patient IDs are used for analytics.

## 4. Access Restrictions
- Analytics users can read approved reporting views.
- Direct access to the raw patient table is denied.
- This follows the principle of least privilege.

## 5. Secret Management
In a real Azure deployment, Azure Key Vault securely stores database credentials and connection secrets. Secrets must never be committed to GitHub.

## 6. Audit Logging
A security audit table is designed to record database users, event types, affected objects, timestamps and event status.

## 7. Data Retention
- Retain data only for the required business and reporting period.
- Review retention requirements periodically.
- Securely remove data after the approved retention period.

## 8. Deployment Status
This project contains Azure SQL-compatible security scripts and governance documentation. Azure Entra ID, Azure Key Vault and production audit integration are documented as design components and are not yet deployed because Azure access is unavailable.
Unity Catalog Permissions

In an Azure Databricks environment, Unity Catalog provides centralized data governance.

Catalog-level permissions control access to data catalogs.

Schema-level permissions control access to schemas.

Table and view permissions control access to individual data objects.

Analytics users should receive access only to approved reporting views.

Identity and Access Assignment

The project defines separate database roles for ingestion, transformation and read-only analytics. In a real deployment, these roles would be assigned to appropriate authenticated users or service identities through Microsoft Entra ID and Azure SQL permissions.

Access Denial Demonstration

The SQL scripts define a restriction that denies the analytics read-only role direct access to the sensitive patient table while allowing access to the approved reporting schema.

Actual permission execution and denial testing remain pending because Azure SQL access is unavailable. This is a documented security design, not a verified live access test.

**Note:** This is a synthetic training project, not a production healthcare compliance certification.