<?php

$servername = ".\\SQLEXPRESS";

$connectionOptions = array(
    "Database" => "AIFreelanceDB",
    "CharacterSet" => "UTF-8",
    "TrustServerCertificate" => true
);

$conn = sqlsrv_connect($servername, $connectionOptions);

if ($conn === false) {
    die(print_r(sqlsrv_errors(), true));
}

