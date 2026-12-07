
<?php
session_start();

if (!isset($_SESSION['ClientID'])) {
    header("Location:Client-login.html");
    exit();
}
?>

<html>
<head>
    <title>AI Connect Dashboard</title>
    <link rel="stylesheet" href="profile.css">
    <link rel="stylesheet" href="../common.css">
</head>

<body>

    <div class="sidebar">

        <h2>AI Projects and Services Freelancing Platform</h2>

        <a href="dashboard.php" class="active">Dashboard</a>
        <a href="profile.php">My Profile</a>
        <a href="ai-services.php">AI Services</a>
        <a href="settings.php">Settings</a>
        <a href="Client-logout.php">Logout</a>

    </div>

    <div class="dashboard-main">

        <h1 class="dashboard-title">
            Welcome to AI Projects and Services Freelancing Platform!
        </h1>

        <div class="welcome-section">

            <h2>
                Hello, <?php echo htmlspecialchars($_SESSION['FirstName'] . ' ' . $_SESSION['LastName']); ?>!
            </h2>

            <p>Welcome to your AI Services Dashboard.</p>

        </div>

        <div class="details">

            <div class="field">

                <label>My Profile</label>

                <p>Manage your personal information.</p>

                <a href="profile.php">View Profile</a>

            </div>

            <div class="field">

                <label>AI Services</label>

                <p>Explore available AI services.</p>

                <a href="ai-services.php">Explore Services</a>

            </div>

        </div>

    </div>

</body>
</html>
