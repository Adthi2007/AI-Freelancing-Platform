<?php
session_start();

if (!isset($_SESSION['ClientID'])) {
    header("Location: Client-login.html");
    exit();
}
?>

<html>
    <head>
        <title>Settings</title>
        <link rel="stylesheet" href="profile.css">
    <link rel="stylesheet" href="../common.css">
    </head>

    <body>
        <div class="sidebar">
            <h2>AI Projects and Services Freelancing Platform</h2>

            <a href="dashboard.php">Dashboard</a>
            <a href="profile.php">My Profile</a>
            <a href="ai-services.php">AI Services</a>
            <a href="settings.php" class="active">Settings</a>
            <a href="Client-logout.php">Logout</a>

        </div>

        <div class="main">

            <div class="topbar">
                <h1 class="page-title">Settings</h1>
                <p class="page-subtitle">Manage your account preferences.</p>
            </div>

            <div class="settings-section">

                <h3>Notification Settings</h3>

                <div class="settings-item">

                    <div>
                        <h4>Email Notifications</h4>
                        <p>Receive updates and notifications through email.</p>
                    </div>

                    <input type="checkbox" checked>

                </div>
            </div>

            <div class="settings-section">

                <h3>Account Settings</h3>

                <div class="settings-item">

                    <div>
                        <h4>Personal Information</h4>
                        <p>Manage your personal information through My Profile.</p>
                    </div>

                    <a href="profile.php" class="settings-btn">
                        Manage Profile
                    </a>

                </div>
            </div>
        </div>
    </body>
</html>
