<?php
session_start();

if (!isset($_SESSION['ClientID'])) {
    header("Location: Client-login.html");
    exit();
}
?>

<html>
<head>
    <title>Logout</title>
    <link rel="stylesheet" href="profile.css">
    <link rel="stylesheet" href="../common.css">
</head>

<body>

    <div class="main" style="margin-left: 0; width: 100%;">

        <div class="logout-container">

            <div class="logout-card">

                <h2>Are you sure you want to logout?</h2>

                <p>
                    Thank you for using AI Projects and Services
                    Freelancing Platform!
                </p>

                <div class="logout-buttons">

                    <a href="dashboard.php" class="logout-no">
                        Cancel
                    </a>

                    <a href="Client-logout-process.php" class="logout-yes"> Yes, Logout </a>

                </div>

            </div>

        </div>

    </div>

</body>
</html>
