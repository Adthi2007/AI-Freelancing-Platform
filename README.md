# AI-Freelancing-Platform
PUSL2019 - AI Projects and Services Freelancing Platform

## Installation (local development)

1. Install Microsoft SQL Server (Express is sufficient), SQL Server Management Studio (SSMS), PHP and Apache (for example XAMPP). Install Microsoft's ODBC Driver for SQL Server and the PHP extensions `sqlsrv` and `pdo_sqlsrv` matching your PHP version and architecture. Verify both extensions are enabled with `php -m`.
2. Download or clone this repository into your web server's document root (for XAMPP, `htdocs/AI-Freelancing-Platform`). Start Apache and SQL Server.
3. Connect to SQL Server in SSMS. On a fresh development instance where `AIFreelanceDB` does not already exist, execute the entire `AIFreelanceDB_Final.sql` script. Review the Messages tab for errors. Do not run this fresh-install script against an existing database or delete an existing database without a backup. Do not run the individual module SQL files on top of the final script.
4. All six modules default to the local SQL Server Express instance `.\\SQLEXPRESS` and database `AIFreelanceDB`. If your installation differs, configure the following environment variables for the PHP/Apache process, then restart Apache. Alternatively, edit the connection defaults locally in the six connection files below.

| Variable | Purpose |
| --- | --- |
| DB_SERVER | SQL Server instance, e.g. localhost or localhost\\SQLEXPRESS |
| DB_NAME | Database name (default AIFreelanceDB) |
| DB_USER | SQL login, if using SQL authentication |
| DB_PASSWORD | Password for that SQL login |

If DB_USER is omitted, the drivers use integrated authentication where supported. Ensure the account running Apache has access to the database, or configure a dedicated SQL login. Never commit real credentials. The development connections trust the local server certificate; use a trusted certificate and enable certificate validation before deploying publicly.

Connection files: `Freelancer/db.php`, `Client/db.php` (PDO), `Project/Project/db.php`, `Proposal/db.php`, `Payment_Review/includes/db.php`, `Admin/includes/db.php`.

5. Visit http://localhost/AI-Freelancing-Platform/index.php (adjust the folder and port if necessary). GitHub itself does not execute PHP or SQL Server.

## Modules and smoke tests

- Freelancer: register, log in, edit profile, add/remove skills and verify the skill count.
- Client: register, log in, edit profile and inspect services.
- Project: browse projects and test creation/editing with a valid client account.
- Proposal: submit a proposal using a valid freelancer, review and assign it using the appropriate client account.
- Payment and Review: test payment records, payment totals and reviews with valid test data.
- Admin: test authorized login and reporting. Inspect `Admin/admin/setup_admin.php` before using it locally to initialize an administrator; restrict or remove setup access afterwards.

Test with disposable data on a fresh local database. The integrated application requires end-to-end testing on PHP and SQL Server before submission; the repository repair alone is not evidence of passing runtime tests.

## Organized project files

- [Database scripts](database/README.md): schema, sample catalog data, functions, views, procedures and triggers.
- [Documentation index](docs/README.md): database features and documentation guidance.
- The six PHP modules remain in their existing directories to preserve their relative paths.
- The root SQL export remains the combined installation option. Do not run both SQL installation methods against the same database.
