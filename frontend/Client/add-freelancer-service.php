<?php
session_start();

if (!isset($_SESSION['FreelancerID'])) {
    header("Location: ../Freelancer/login.html");
    exit();
}

require_once 'db.php';

$sql = "SELECT ServiceID, ServiceName
        FROM dbo.AI_Service
        ORDER BY ServiceName";

$stmt = $conn->prepare($sql);
$stmt->execute();

$aiServices = $stmt->fetchAll(PDO::FETCH_ASSOC);

$message = "";

if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    $freelancerID = $_SESSION['FreelancerID'];
    $serviceID = $_POST['service_id'];
    $description = trim($_POST['description']);
    $price = $_POST['price'];

    if ($description === "" || !is_numeric($price) || $price < 0) {
        $message = "Please enter a valid description and price.";
    } else {
        $sql = "INSERT INTO dbo.Freelancer_Service
                (FreelancerID, ServiceID, Description, Price)
                VALUES (:freelancerID, :serviceID, :description, :price)";

        $stmt = $conn->prepare($sql);

        $stmt->execute([
            ':freelancerID' => $freelancerID,
            ':serviceID' => $serviceID,
            ':description' => $description,
            ':price' => $price
        ]);

        header("Location: freelancer-services.php");
        exit();
    }
}
?>

<html>
    <head>
        <title>Add Freelancer Service</title>
        <link rel="stylesheet" href="profile.css">
    <link rel="stylesheet" href="../common.css">
    </head>
    <body>
        <div class="main service-form-page">

            <h1 class="service-form-title">Add New Service</h1>
            <p class="service-form-subtitle"> Select an AI service and provide your description and price. </p>
            <p><?php echo htmlspecialchars($message); ?></p>

            <form method="POST" class="service-form">

                <label>Choose AI Service</label>
                <select name="service_id" required>
                    <option value="">Select a service</option>
                    <?php foreach ($aiServices as $service): ?>
                        <option value="<?php echo $service['ServiceID']; ?>">
                            <?php echo htmlspecialchars($service['ServiceName']); ?>
                        </option>
                    <?php endforeach; ?>
                </select>
                <br><br>

                <label>Service Description</label>
                <textarea name="description" maxlength="250" required></textarea>
                <br><br>

                <label>Price (Rs.)</label>
                <input type="number" name="price" min="0" step="0.01" required>
                <br><br>

                <button type="submit" class="form-submit-btn"> Save Service </button>
                <a href="freelancer-services.php" class="form-cancel-btn"> Cancel </a>
            </form>
        </div>
    </body>
</html>
