# AI Freelancing Platform

**PUSL2019 – Information Management & Retrieval**

A group-developed web application connecting clients with freelancers who provide AI-related projects and services. The platform supports freelancer profiles and skills, client management, project posting, proposals and assignments, payment records, reviews and administrative reporting.

## Technology stack

- HTML and CSS — user interface
- PHP — server-side pages, authentication and application logic
- Microsoft SQL Server (T-SQL) — relational database, queries and database programmability
- XAMPP / Apache and SQL Server Management Studio (SSMS) — local development

## Repository structure

```text
AI-Freelancing-Platform/
├── backend/          # Preserved database connection files by module
├── database/
│   ├── AIFreelanceDB_Final.sql
│   ├── schema.sql
│   ├── sample_data.sql
│   ├── functions.sql
│   ├── procedures.sql
│   ├── triggers.sql
│   ├── views.sql
│   ├── modules/      # Original member SQL scripts
│   └── README.md
├── docs/
│   ├── DB_diagram.png
│   └── ER_Diagram.jpeg
├── frontend/        # PHP/HTML pages, handlers, assets and module connections
│   ├── Admin/
│   ├── Client/
│   ├── Freelancer/
│   ├── Payment_Review/
│   ├── Project/
│   ├── Proposal/
│   ├── common.css
│   └── index.php
├── .github/          # Automated test configuration
├── .gitattributes
├── .gitignore
└── README.md
```

The PHP application retains its original module-relative paths under `frontend/`. The connection files in `backend/` are preserved copies, not a separate API server.

## Main modules

| Module | Functionality |
| --- | --- |
| Freelancer Management | Registration, login, profiles and AI skills |
| Client Management | Client accounts, profiles and AI service management |
| Project Management | Project posting, browsing, editing and requirements |
| Proposal and Assignment | Proposal submission, review and assignment |
| Payment and Review | Payment recording, history and project reviews |
| Admin and Reporting | Administration, categories and reporting |

## Database

The integrated database is named `AIFreelanceDB` and contains 14 tables. Database programmability includes:

| Type | Implemented objects |
| --- | --- |
| Triggers | `trg_AfterProjectAssignment`, `trg_Payment_RecalculateProject` |
| User-defined functions | `GetTotalSkills`, `GetProjectPaidAmount` |
| Views | `vw_FreelancerAIServices`, `vw_AdminProjectReport` |
| Stored procedures | `GeneratePaymentReport`, `GetProjectsByClient` |

- [Database diagram](docs/DB_diagram.png)
- [ER diagram](docs/ER_Diagram.jpeg)
- [Database setup and separate SQL scripts](database/README.md)

## Local installation

### 1. Prerequisites

Install SQL Server (Express is sufficient), SSMS, Apache/PHP (for example XAMPP), Microsoft's ODBC Driver for SQL Server and the matching PHP extensions `sqlsrv` and `pdo_sqlsrv`. Verify the extensions with `php -m`.

### 2. Download the project

Clone the repository or download its ZIP file and extract it into `C:\xampp\htdocs\AI-Freelancing-Platform`. Start Apache and SQL Server.

```bash
git clone https://github.com/Adthi2007/AI-Freelancing-Platform.git
```

### 3. Install the database

Connect to SQL Server in SSMS. On a fresh development instance where `AIFreelanceDB` does not already exist, open and execute [database/AIFreelanceDB_Final.sql](database/AIFreelanceDB_Final.sql). Review the Messages tab for errors. Do not execute the fresh-install script against an existing database without a backup.

The separate SQL files are an alternative installation method, with catalog-only sample data; see [database/README.md](database/README.md). Do not run both installation methods or the individual member scripts on top of the integrated database.

### 4. Configure the database connection

The six application modules default to the local SQL Server Express instance `.\SQLEXPRESS` and database `AIFreelanceDB`. Set the following variables in the PHP/Apache environment if required, then restart Apache.

| Variable | Purpose |
| --- | --- |
| DB_SERVER | SQL Server instance |
| DB_NAME | Database name |
| DB_USER | SQL authentication login (if required) |
| DB_PASSWORD | SQL authentication password (if required) |

The active application connection files are:

- `frontend/Freelancer/db.php`
- `frontend/Client/db.php`
- `frontend/Project/Project/db.php`
- `frontend/Proposal/db.php`
- `frontend/Payment_Review/includes/db.php`
- `frontend/Admin/includes/db.php`

When using integrated authentication, ensure the account running Apache has database access. Never publish real credentials. Use trusted certificates and appropriate authentication for production deployment.

### 5. Run the website

Open:

```text
http://localhost/AI-Freelancing-Platform/frontend/index.php
```

Adjust the folder name or port to your local setup. Prefer configuring Apache's document root to the `frontend/` directory rather than serving the entire repository; in that case use the corresponding local URL ending in `/index.php`. GitHub itself does not execute PHP or SQL Server.

## Testing

Use disposable test data. Verify registration, login, profiles and skills, client services, project posting, proposals, assignments, payments, reviews and admin reports. Inspect and restrict the admin setup page before use. The automated GitHub Actions workflow checks PHP syntax, shared stylesheet paths, homepage links, database installation, SQL functions, database connections and basic HTTP access. Review the latest workflow result; passing smoke tests does not establish full end-to-end functionality.

## Contributors

Developed collaboratively by the six group members for the PUSL2019 coursework. Original member source files and commit history are retained.
