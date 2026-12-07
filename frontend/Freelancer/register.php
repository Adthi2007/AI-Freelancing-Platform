<?php
include "db.php";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $fullname = $_POST['fullname'];
    $email = $_POST['email'];
    $phone = $_POST['phone'];
    $country = $_POST['country'];
    $bio = $_POST['bio'];
    $password = $_POST['password'] ?? '';

    if (strlen($password) < 8) {
        exit("Password must contain at least 8 characters.");
    }

    $passwordHash = password_hash(
        $password, PASSWORD_DEFAULT
    );

    $sql = "INSERT INTO dbo.Freelancer
            (FullName, Email, Phone, Country, Bio, PasswordHash)
            VALUES (?, ?, ?, ?, ?, ?)";

    $params = array(
        $fullname,
        $email,
        $phone,
        $country,
        $bio,
        $passwordHash
    );

    $stmt = sqlsrv_query($conn, $sql, $params);

    if ($stmt !== false) {
        header("Location: login.html");
        exit();
    } else {
        echo "Registration failed.";
    }
}
?>