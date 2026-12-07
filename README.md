# AI Freelancing Platform

PUSL2019 – Information Management & Retrieval. Group project using PHP and Microsoft SQL Server.

## Project structure

- `frontend/` — homepage and six PHP/HTML/CSS modules; PHP request handlers stay alongside their pages to preserve relative links.
- `backend/` — six database connection implementations; frontend connection wrappers load these files.
- `database/` — complete SQL export, categorized SQL scripts and original member SQL scripts.
- `docs/` — documentation index (diagram images to be supplied).
- `.github/` — automated project checks.

## Local installation

1. Install XAMPP or Apache/PHP, SQL Server Express, SSMS, Microsoft ODBC Driver and matching PHP `sqlsrv` and `pdo_sqlsrv` extensions. Verify with `php -m`.
2. Download or clone into `C:\xampp\htdocs\AI-Freelancing-Platform`. Start Apache and SQL Server. For a safer deployment, configure the web document root to point at `frontend/`, not the entire repository.
3. On a fresh SQL Server instance where `AIFreelanceDB` does not exist, run `database/AIFreelanceDB_Final.sql` in SSMS. Review errors. Do not execute it on an existing working database. Alternatively use the separate scripts in `database/README.md` (catalog-only sample data).
4. The backend connection files default to `.\\SQLEXPRESS` and `AIFreelanceDB`. Configure `DB_SERVER`, `DB_NAME`, `DB_USER`, `DB_PASSWORD` in the PHP/Apache environment if required. Never commit real credentials. Restart Apache after configuration changes.
5. Visit http://localhost/AI-Freelancing-Platform/frontend/index.php (adjust folder and port). If using `frontend/` as the document root, visit `/index.php` instead.

## Testing

Test each module: freelancer registration/profile/skills; client registration/profile/services; project posting; proposals and assignment; payments and reviews; admin reporting. Use disposable test data. GitHub does not itself run the PHP website. This reorganization requires runtime verification before merging.
