# Database scripts

These scripts are organized from this group's existing SQL Server export. They are an alternative to the root `AIFreelanceDB_Final.sql`, not additional scripts to run after it.

On a fresh SQL Server instance where `AIFreelanceDB` does not exist, execute in SSMS in this order:

1. `schema.sql` — database, tables, keys, defaults and constraints.
2. `sample_data.sql` — AI service, AI skill and service category catalog entries only.
3. `functions.sql` — both scalar UDFs.
4. `views.sql` — both views.
5. `procedures.sql` — both stored procedures.
6. `triggers.sql` — both triggers and enable statements.

Register fictional test accounts and populate linked project/service/payment records using the application for runtime demonstrations. The split sample script intentionally omits account and transactional records; it is not a full demo data export. Do not run both installation methods on the same database. The split files have not been executed on SQL Server.
