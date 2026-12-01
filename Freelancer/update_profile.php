<?php
session_start();

if (!isset($_SESSION['FreelancerID'])) {
    header("Location: login.html");
    exit();
}

include "db.php";

require_once "csrf.php";

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    verifyCSRF();

    $id = (int) $_SESSION['FreelancerID'];

    $fullname = trim($_POST['fullname']);
    $email = trim($_POST['email']);
    $phone = $_POST['phone'];
    $country = $_POST['country'];
    $bio = $_POST['bio'];

    if ($fullname == "" ||
        !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        exit("Please enter valid details.");
    }

    $sql = "UPDATE dbo.Freelancer
            SET FullName = ?,
                Email = ?,
                Phone = ?,
                Country = ?,
                Bio = ?
            WHERE FreelancerID = ?";

    $params = array(
        $fullname,
        $email,
        $phone,
        $country,
        $bio,
        $id
    );

    $stmt = sqlsrv_query($conn, $sql, $params);

    if ($stmt !== false) {

        $_SESSION['FullName'] = $fullname;

        header("Location: profile.php");
        exit();

    } else {
        echo "Profile update failed.";
    }
}
?>