<?php

$serverName = ".\\SQLEXPRESS";

$connectionOptions = [
    "Database" => "AIFreelanceDB",
    "CharacterSet" => "UTF-8",
    "TrustServerCertificate" => true
];

$conn = sqlsrv_connect(
    $serverName,
    $connectionOptions
);

if ($conn === false) {
    die(print_r(sqlsrv_errors(), true));
}

?>