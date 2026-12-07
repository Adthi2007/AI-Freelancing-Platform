# Backend

Database connection implementations for all six PHP modules. The corresponding frontend `db.php` files are compatibility wrappers. Other PHP request handlers remain in their original module-relative locations under frontend to avoid breaking forms, sessions and redirects. Configure database credentials via environment variables, not committed secrets.
