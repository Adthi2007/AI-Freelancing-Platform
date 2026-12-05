<?php
// Configure SQL Server connection using environment variables or edit below.
$server = getenv('DB_SERVER') ?: '.\SQLEXPRESS';
$database = getenv('DB_NAME') ?: 'AIFreelanceDB';
$username = getenv('DB_USER') ?: '';
$password = getenv('DB_PASSWORD') ?: '';
$connectionInfo = ['Database'=>$database, 'CharacterSet'=>'UTF-8','TrustServerCertificate'=>true];
if ($username !== '') { $connectionInfo['UID']=$username; $connectionInfo['PWD']=$password; }
$conn = sqlsrv_connect($server, $connectionInfo);
if (!$conn) { http_response_code(500); exit('Database connection failed. Check includes/db.php settings.'); }
