# Database installation

Use either `AIFreelanceDB_Final.sql` for the combined export on a fresh SQL Server instance, or the split scripts below. Do not run both on the same database.

1. schema.sql
2. sample_data.sql (catalog data only)
3. functions.sql
4. views.sql
5. procedures.sql
6. triggers.sql

The `modules/` directory preserves the original member scripts for reference; do not execute them on top of the integrated installation. Create fictional accounts and related records for testing. The split scripts have not been runtime-tested.
