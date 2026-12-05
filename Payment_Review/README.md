# Member 05 — Payment & Review Management

This is a standalone module for payment recording/history and project reviews. It uses PHP with Microsoft SQL Server (`sqlsrv`) and your existing `AIFreelanceDB`.

## Setup
1. Ensure the existing `dbo.Freelancer` table is created. The uploaded freelancer SQL is retained under `integration_reference/`; run it only if needed and avoid duplicate seed rows.
2. Run `database/00_RequiredSupportSchema.sql` to create missing Client, Project, Proposal, ServiceCategory, AdminUser support tables (the module's pages need Client and Project). Review first if your team already has these tables.
3. Run `database/01_Member05_PaymentReview.sql` to create Payment, Review, and payment recalculation trigger.
4. Configure `includes/db.php` (server/database/user/password) or environment variables `DB_SERVER`, `DB_NAME`, `DB_USER`, `DB_PASSWORD`.
5. Copy this folder into your PHP web root and open `index.php`.

## Pages
- `payments/record.php`: records a payment for a project with an assigned freelancer.
- `payments/history.php`: payment history.
- `reviews/index.php`: submit/display reviews for completed projects.

## SQL objects
- Payment and Review tables with constraints.
- Trigger `trg_Payment_RecalculateProject` updates project PaidAmount/PaymentStatus after insert/update/delete.

This starter does not connect to a real payment gateway. Use authentication and server-side participant identity checks before production.
