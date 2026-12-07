<?php
session_start();

if (!isset($_SESSION['FreelancerID'])) {
    header("Location: ../Freelancer/login.html");
    exit();
}

require_once 'db.php';

$freelancerID = $_SESSION['FreelancerID'];

if (!isset($_GET['id']) || !is_numeric($_GET['id'])) {
    die("Invalid service ID.");
}

$serviceID = (int) $_GET['id'];

$sql = "SELECT FSID, ServiceName, Description, Price
        FROM dbo.vw_FreelancerAIServices
        WHERE FSID = :fsid
        AND FreelancerID = :freelancerID";

$stmt = $conn->prepare($sql);
$stmt->execute([
    ':fsid' => $serviceID,
    ':freelancerID' => $freelancerID
]);

$service = $stmt->fetch(PDO::FETCH_ASSOC);

if (!$service) {
    die("Service not found or you are not allowed to edit it.");
}

$message = "";

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $description = trim($_POST['description'] ?? '');
    $price = $_POST['price'] ?? '';

    if ($description === '' || strlen($description) > 250 ||
        !is_numeric($price) || $price < 0) {

        $message = "Please enter a valid description and price.";

    } else {

        $sql = "UPDATE dbo.Freelancer_Service
                SET Description = :description,
                    Price = :price
                WHERE FSID = :fsid
                AND FreelancerID = :freelancerID";

        $stmt = $conn->prepare($sql);

        $stmt->execute([
            ':description' => $description,
            ':price' => $price,
            ':fsid' => $serviceID,
            ':freelancerID' => $freelancerID
        ]);

        header("Location: freelancer-services.php");
        exit();
    }
}
?>

<html>
    <head>
        <title>Edit Freelancer Service</title>
        <link rel="stylesheet" href="profile.css">
    <link rel="stylesheet" href="../common.css">
    </head>
    <body>
        <div class="main service-form-page">
            
        <h1 class="service-form-title">Edit Service</h1>
        <p class="service-form-subtitle"> Update your service description and price </p>

        <form method="POST" class="service-form">

                <label>AI Service</label>
                <input type="text" value="<?php echo htmlspecialchars($service['ServiceName']); ?>" readonly>

                <label>Service Description</label>
                <textarea name="description" maxlength="250" required><?php echo htmlspecialchars($service['Description']); ?></textarea>

                <label>Price (Rs.)</label>
                <input type="number" name="price" min="0" step="0.01" value="<?php echo htmlspecialchars((string)$service['Price']); ?>" required>

                <button type="submit" class="form-submit-btn"> Update Service </button>
                <a href="freelancer-services.php" class="form-cancel-btn"> Cancel </a>

            </form>
        </div>
    </body>
</html>
