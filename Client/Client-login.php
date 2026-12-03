
<?php
session_start();

require_once 'db.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';

    $sql = "SELECT ClientID, FirstName, LastName, Email, Password
            FROM dbo.Client
            WHERE Email = :email";

    $stmt = $conn->prepare($sql);
    $stmt->execute([':email' => $email]);

    $client = $stmt->fetch(PDO::FETCH_ASSOC);

    if ($client && password_verify($password, $client['Password'])) {

        $_SESSION['ClientID'] = $client['ClientID'];
        $_SESSION['FirstName'] = $client['FirstName'];
        $_SESSION['LastName'] = $client['LastName'];
        $_SESSION['Email'] = $client['Email'];

        header("Location: dashboard.php");
        exit();

    } else {
        echo "Invalid email or password.";
    }

} else {
    echo "Invalid request.";
}
?>
