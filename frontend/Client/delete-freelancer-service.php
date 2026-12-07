
<?php
session_start();

if (!isset($_SESSION['FreelancerID'])) {
    header("Location: ../Freelancer/login.html");
    exit();
}

require_once 'db.php';

$freelancerID = $_SESSION['FreelancerID'];

if (!isset($_GET['id']) || !is_numeric($_GET['id'])) {
    header("Location: freelancer-services.php");
    exit();
}

$serviceID = (int) $_GET['id'];

$sql = "DELETE FROM dbo.Freelancer_Service
        WHERE FSID = :fsid
        AND FreelancerID = :freelancerID";

$stmt = $conn->prepare($sql);

$stmt->execute([
    ':fsid' => $serviceID,
    ':freelancerID' => $freelancerID
]);

header("Location: freelancer-services.php");
exit();
?>
