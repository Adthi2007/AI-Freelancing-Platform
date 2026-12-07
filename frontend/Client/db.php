<?php
$serverName = getenv('DB_SERVER') ?: '.\\SQLEXPRESS';
$databaseName = getenv('DB_NAME') ?: 'AIFreelanceDB';
$username = getenv('DB_USER');
$password = getenv('DB_PASSWORD');
try {
    $dsn = "sqlsrv:Server=$serverName;Database=$databaseName;Encrypt=yes;TrustServerCertificate=yes";
    $conn = $username !== false && $username !== ''
        ? new PDO($dsn, $username, $password === false ? '' : $password)
        : new PDO($dsn);
    $conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    error_log($e->getMessage());
    http_response_code(500);
    exit('Database connection failed. Check SQL Server and DB settings.');
}
