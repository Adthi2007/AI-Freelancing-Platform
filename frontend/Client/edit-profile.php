<?php
session_start();

if (!isset($_SESSION['ClientID'])) {
    header("Location: Client-login.html");
    exit();
}

require_once 'db.php';

$clientID = $_SESSION['ClientID'];
$error = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $firstName = trim($_POST['first_name'] ?? '');
    $lastName = trim($_POST['last_name'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $contact = trim($_POST['contact'] ?? '');
    $address = trim($_POST['address'] ?? '');

    if ($firstName === '' || $lastName === '' ||
        $email === '' || $contact === '' || $address === '') {

        $error = "Please fill in all fields.";

    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {

        $error = "Please enter a valid email address.";

    } else {

        try {
            $sql = "UPDATE dbo.Client
                    SET FirstName = :firstName,
                        LastName = :lastName,
                        Email = :email,
                        ContactNo = :contact,
                        Address = :address
                    WHERE ClientID = :clientID";

            $stmt = $conn->prepare($sql);

            $stmt->execute([
                ':firstName' => $firstName,
                ':lastName' => $lastName,
                ':email' => $email,
                ':contact' => $contact,
                ':address' => $address,
                ':clientID' => $clientID
            ]);

            $_SESSION['FirstName'] = $firstName;
            $_SESSION['LastName'] = $lastName;
            $_SESSION['Email'] = $email;

            header("Location: profile.php");
            exit();

        } catch (PDOException $e) {

            if ($e->getCode() == "23000") {
                $error = "This email address is already registered.";
            } else {
                $error = "Unable to update your profile. Please try again.";
                error_log($e->getMessage());
            }
        }
    }
}

$sql = "SELECT FirstName, LastName, Email, ContactNo, Address
        FROM dbo.Client
        WHERE ClientID = :clientID";

$stmt = $conn->prepare($sql);
$stmt->execute([':clientID' => $clientID]);

$client = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$client) {
    die("Client information not found.");
}
?>

<html>
    <head>
        <title>Edit Client Profile</title>
        <link rel="stylesheet" href="profile.css?v=4">
    <link rel="stylesheet" href="../common.css">
    </head>

    <body>
        <div class="sidebar">
            <h2>AI Projects and Services Freelancing Platform</h2>

            <a href="dashboard.php">Dashboard</a>
            <a href="profile.php" class="active">My Profile</a>
            <a href="ai-services.php">AI Services</a>
            <a href="settings.php">Settings</a>
            <a href="Client-logout.php">Logout</a>

        </div>

        <div class="main">

            <div class="topbar">
                <h2>Edit Profile</h2>
                <span>Update your information</span>
            </div>

            <div class="profile-card">

                <h3>Personal Information</h3>

                <?php if ($error !== ""): ?>
                    <p style="color:red;">
                        <?php echo htmlspecialchars($error); ?>
                    </p>
                <?php endif; ?>

                <form action="edit-profile.php" method="POST">

                    <div class="edit-details">

                        <div class="edit-field">
                            <label>First Name</label>
                            <input type="text" name="first_name"
                                value="<?php echo htmlspecialchars($client['FirstName']); ?>"
                                required>
                        </div>

                        <div class="edit-field">
                            <label>Last Name</label>
                            <input type="text" name="last_name"
                                value="<?php echo htmlspecialchars($client['LastName']); ?>"
                                required>
                        </div>

                        <div class="edit-field">
                            <label>Email Address</label>
                            <input type="email" name="email"
                                value="<?php echo htmlspecialchars($client['Email']); ?>"
                                required>
                        </div>

                        <div class="edit-field">
                            <label>Contact Number</label>
                            <input type="text" name="contact"
                                value="<?php echo htmlspecialchars($client['ContactNo']); ?>"
                                required>
                        </div>

                        <div class="edit-fieldfull">
                            <label>Address</label>
                            <textarea name="address" rows="3"
                                required><?php echo htmlspecialchars($client['Address']); ?></textarea>
                        </div>
                    </div>

                    <div class="buttons">

                        <a href="profile.php" class="cancel-btn">
                            Cancel
                        </a>

                        <button type="submit" class="save-btn">
                            Save Changes
                        </button>

                    </div>
                </form>
            </div>
        </div>
    </body>
</html>
