
<?php

require_once 'db.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $firstName = trim($_POST['first_name'] ?? '');
    $lastName  = trim($_POST['last_name'] ?? '');
    $email     = trim($_POST['email'] ?? '');
    $contact   = trim($_POST['contact'] ?? '');
    $address   = trim($_POST['address'] ?? '');
    $password  = $_POST['password'] ?? '';

    if (
        $firstName === '' ||
        $lastName === '' ||
        $email === '' ||
        $contact === '' ||
        $address === '' ||
        $password === ''
    ) {
        die("Please fill in all fields.");
    }

    if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        die("Please enter a valid email address.");
    }

    $hashedPassword = password_hash($password, PASSWORD_DEFAULT);

    try {

        $sql = "INSERT INTO dbo.Client
                (FirstName, LastName, Email, ContactNo, Address, Password)
                VALUES
                (:firstName, :lastName, :email, :contact, :address, :password)";

        $stmt = $conn->prepare($sql);

        $stmt->execute([
            ':firstName' => $firstName,
            ':lastName'  => $lastName,
            ':email'     => $email,
            ':contact'   => $contact,
            ':address'   => $address,
            ':password'  => $hashedPassword
        ]);

        $clientID = $conn->lastInsertId();

        session_start();

        $_SESSION['ClientID'] = $clientID;
        $_SESSION['FirstName'] = $firstName;
        $_SESSION['LastName'] = $lastName;
        $_SESSION['Email'] = $email;

        header("Location: dashboard.php");
        exit();

    } catch (PDOException $e) {

        if ($e->getCode() == "23000") {

            echo "This email address is already registered.";

        } else {

            echo "Registration failed. Please try again.";
        }
    }

} else {

    echo "Invalid request.";

}

?>
