<?php

$serverName = '.\SQLEXPRESS';
$databaseName = 'AIFreelanceDB';

try {
    $conn = new PDO(
        "sqlsrv:Server=$serverName;Database=$databaseName;Encrypt=yes;TrustServerCertificate=yes"
    );

    $conn->setAttribute(
        PDO::ATTR_ERRMODE,
        PDO::ERRMODE_EXCEPTION
    );

} catch (PDOException $e) {
    error_log($e->getMessage());
    die("Database connection failed.");
}
?>