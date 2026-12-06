<?php
$server = getenv('DB_SERVER') ?: '.\\SQLEXPRESS';
$database = getenv('DB_NAME') ?: 'AIFreelanceDB';
$username = getenv('DB_USER');
$password = getenv('DB_PASSWORD');
$connectionInfo = ['Database' => $database, 'CharacterSet' => 'UTF-8', 'TrustServerCertificate' => true];
if ($username !== false && $username !== '') {
    $connectionInfo['UID'] = $username;
    $connectionInfo['PWD'] = $password === false ? '' : $password;
}
$conn = sqlsrv_connect($server, $connectionInfo);
if ($conn === false) {
    error_log(print_r(sqlsrv_errors(), true));
    http_response_code(500);
    exit('Database connection failed. Check SQL Server and DB settings.');
}
