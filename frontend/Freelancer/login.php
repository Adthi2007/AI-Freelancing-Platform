<?php
session_start();
include "db.php";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $email = $_POST['email'];
    $password = $_POST['password'];

    $sql = "SELECT FreelancerID, FullName, PasswordHash
            FROM dbo.Freelancer
            WHERE Email = ?";

    $stmt = sqlsrv_query($conn, $sql, array($email));

    if ($stmt === false) {
        exit("Database error.");
    }

    $user = sqlsrv_fetch_array($stmt, SQLSRV_FETCH_ASSOC);

    if ($user && !empty($user['PasswordHash']) &&
        password_verify($password, $user['PasswordHash'])) {

        session_regenerate_id(true);

        $_SESSION['FreelancerID'] = $user['FreelancerID'];
        $_SESSION['FullName'] = $user['FullName'];

        header("Location: profile.php?id=" . $user['FreelancerID']);
        exit();

    } else {
        echo "Invalid email or password.";
    }
}
?>