<?php
session_start();

if (!isset($_SESSION['FreelancerID'])) {
    header("Location: login.html");
    exit();
}

include "db.php";
require_once "csrf.php";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    verifyCSRF();

    $id = (int) $_SESSION['FreelancerID'];

    $skillid = filter_var(
        $_POST['skillid'] ?? '',
        FILTER_VALIDATE_INT
    );

    if ($skillid === false || $skillid < 1) {
        exit("Invalid skill.");
    }

    $sql = "DELETE FROM dbo.Freelancer_Skill
            WHERE FreelancerID = ?
            AND SkillID = ?";

    $params = array($id, $skillid);

    $stmt = sqlsrv_query($conn, $sql, $params);

    if ($stmt === false) {
        exit("Unable to remove skill.");
    }

    header("Location: skills.php");
    exit();

} else {

    header("Location: skills.php");
    exit();
}
?>