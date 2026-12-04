<?php

$serverName = ".\\SQLEXPRESS";

$connectionOptions = [
    "Database" => "AIFreelanceDB",
    "TrustServerCertificate" => true
];

$conn = sqlsrv_connect($serverName, $connectionOptions);

if ($conn) {

} else {
    die(print_r(sqlsrv_errors(), true));
}

?>