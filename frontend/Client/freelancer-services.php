<?php
session_start();

require_once 'db.php';

$role = $_SESSION['Role'] ?? 'Freelancer';

if ($role === 'Admin') {
    $sql = "SELECT * FROM dbo.vw_FreelancerAIServices
            ORDER BY FSID DESC";
    $stmt = $conn->prepare($sql);
    $stmt->execute();
} else {
    if (!isset($_SESSION['FreelancerID'])) {
        header("Location: ../Freelancer/login.html");
        exit();
    }

    $sql = "SELECT * FROM dbo.vw_FreelancerAIServices
            WHERE FreelancerID = :freelancerID
            ORDER BY FSID DESC";

    $stmt = $conn->prepare($sql);
    $stmt->execute([
        ':freelancerID' => $_SESSION['FreelancerID']
    ]);
}

$services = $stmt->fetchAll(PDO::FETCH_ASSOC);
?>

<html>
    <head>
        <title>Freelancer Services</title>
        <link rel="stylesheet" href="profile.css?v=5">
    <link rel="stylesheet" href="../common.css">
    </head>

    <body>
        <div class="sidebar">
            <h2>AI Projects and Services Freelancing Platform</h2>

            <a href="../Freelancer/profile.php">My Profile</a>
            <a href="../Freelancer/skills.php">My Skills</a>
            <a href="freelancer-services.php" class="active">My Services</a>
            <a href="freelancer-services_logout.php">Logout</a>
        </div>

        <div class="main">

            <div class="freelancer-heading">
                <h1>Freelancer Services</h1>
                <p>Manage your AI services offered to clients.</p>
            </div>

            <?php if ($role !== 'Admin'): ?>
                <a href="add-freelancer-service.php" class="freelancer-add-btn"> Add New Service </a>
            <?php endif; ?>

            <div class="freelancer-service-grid">

                <?php if (count($services) > 0): ?>

                    <?php foreach ($services as $service): ?>

                        <div class="freelancer-service-box">
                            <h3>
                                <?php echo htmlspecialchars($service['ServiceName']); ?>
                            </h3>

                            <p>
                                <?php echo htmlspecialchars($service['Description']); ?>
                            </p>

                            <p class="freelancer-category">
                                Category:
                                <?php echo htmlspecialchars($service['Category']); ?>
                            </p>

                            <p class="freelancer-price">
                                Rs. <?php echo number_format((float)$service['Price'], 2); ?>
                            </p>

                            <?php if ($role !== 'Admin'): ?>
                                <div class="freelancer-service-actions">

                                    <a href="edit-freelancer-service.php?id=<?php echo (int)$service['FSID']; ?>"
                                    class="freelancer-edit-btn">
                                        Edit
                                    </a>

                                    <a href="delete-freelancer-service.php?id=<?php echo (int)$service['FSID']; ?>"
                                    class="freelancer-delete-btn"
                                    onclick="return confirm('Are you sure you want to delete this service?');">
                                        Delete
                                    </a>

                                </div>
                            <?php endif; ?>

                        </div>

                    <?php endforeach; ?>

                <?php else: ?>

                    <div class="freelancer-empty-message">
                        <h3>No Services Added Yet</h3>
                        <p>You haven't added any AI services to your profile.</p>

                        <?php if ($role !== 'Admin'): ?>
                            <a href="add-freelancer-service.php" class="freelancer-add-btn">
                                Add Your First Service
                            </a>
                        <?php endif; ?>
                    </div>
                <?php endif; ?>
            </div>
        </div>
    </body>
</html>
