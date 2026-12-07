
<?php
session_start();

if (!isset($_SESSION['ClientID'])) {
    header("Location:Client-login.html");
    exit();
}

require_once 'db.php';

$sql = "SELECT ServiceID, ServiceName, Description, Category
        FROM dbo.AI_Service
        ORDER BY ServiceID ASC";

$stmt = $conn->prepare($sql);
$stmt->execute();

$services = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>

<html>
    <head>
        <title>AI Services</title>
        <link rel="stylesheet" href="profile.css">
    <link rel="stylesheet" href="../common.css">
    </head>
    <body>
        <div class="sidebar">

            <h2>AI Projects and Services Freelancing Platform</h2>

            <a href="dashboard.php">Dashboard</a>
            <a href="profile.php">My Profile</a>
            <a href="ai-services.php" class="active">AI Services</a>
            <a href="settings.php">Settings</a>
            <a href="Client-logout.php">Logout</a>

        </div>

        <div class="main">

            <h1 class="page-title">AI Services</h1>

            <p class="page-subtitle">
                Explore Our AI Services
            </p>
                    
            <div class="AIservice-grid">

                <?php foreach ($services as $service): ?>

                    <div class="AIservice-box">

                        <h3>
                            <?php echo htmlspecialchars($service['ServiceName']); ?>
                        </h3>

                        <p>
                            <?php echo htmlspecialchars($service['Description']); ?>
                        </p>
                        <br>
                        <small>
                            Category:
                            <?php echo htmlspecialchars($service['Category']); ?>
                        </small>

                    </div>

                <?php endforeach; ?>

            </div>
        </div>
    </body>
</html>
