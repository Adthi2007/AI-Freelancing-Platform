<?php
session_start();

if (!isset($_SESSION['ClientID'])) {
    header("Location: Client-login.html");
    exit();
}

require_once 'db.php';

$sql = "SELECT ClientID, FirstName, LastName, Email, ContactNo, Address
        FROM dbo.Client
        WHERE ClientID = :clientID";

$stmt = $conn->prepare($sql);
$stmt->execute([
    ':clientID' => $_SESSION['ClientID']
]);

$client = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$client) {
    session_unset();
    session_destroy();
    header("Location: Client-login.html");
    exit();
}

$initials = strtoupper(
    substr($client['FirstName'], 0, 1) .
    substr($client['LastName'], 0, 1)
);
?>

<html>
    <head>
        <title>Client Profile</title>
        <link rel="stylesheet" href="profile.css">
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
                <h2>My Profile</h2>
            </div>

            <div class="profile_card">

                <div class="profile_header">

                    <div class="profile_img">
                        <span><?php echo htmlspecialchars($initials); ?></span>
                    </div>

                    <div class="profile_info">
                        <h1>
                            <?php echo htmlspecialchars(
                                $client['FirstName'] . ' ' . $client['LastName']
                            ); ?>
                        </h1>

                        <span class="status">Active Account</span>
                    </div>

                    <a href="edit-profile.php" class="edit-btn">
                        Edit Profile
                    </a>

                </div>

                <hr>

                <div class="heading">
                    <h2>Personal Information</h2>
                </div>

                <div class="profile-details">

                    <div class="profile-field">
                        <label>Client ID</label>
                        <p><?php echo htmlspecialchars((string)$client['ClientID']); ?></p>
                    </div>

                    <div class="profile-field">
                        <label>First Name</label>
                        <p><?php echo htmlspecialchars($client['FirstName']); ?></p>
                    </div>

                    <div class="profile-field">
                        <label>Last Name</label>
                        <p><?php echo htmlspecialchars($client['LastName']); ?></p>
                    </div>

                    <div class="profile-field">
                        <label>Email Address</label>
                        <p><?php echo htmlspecialchars($client['Email']); ?></p>
                    </div>

                    <div class="profile-field">
                        <label>Contact Number</label>
                        <p><?php echo htmlspecialchars($client['ContactNo']); ?></p>
                    </div>

                    <div class="field-full">
                        <label>Address</label>
                        <p><?php echo htmlspecialchars($client['Address']); ?></p>
                    </div>
                </div>

                <hr>

                <div class="account">
                    <h3>Account Information</h3>
                    <br>
                    <p><strong>Account Status:</strong> Active</p>
                </div>
            </div>
        </div>
    </body>
</html>
