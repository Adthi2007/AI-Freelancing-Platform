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

    $experience = filter_var(
        $_POST['experience'] ?? '',
        FILTER_VALIDATE_INT
    );

    if ($skillid === false || $skillid < 1 ||
        $experience === false || $experience < 0) {

        exit("Invalid skill or experience.");
    }

    $checkSql = "SELECT SkillID
                 FROM dbo.Freelancer_Skill
                 WHERE FreelancerID = ?
                 AND SkillID = ?";

    $checkStmt = sqlsrv_query(
        $conn,
        $checkSql,
        array($id, $skillid)
    );

    if ($checkStmt === false) {
        exit("Database error.");
    }

    if (sqlsrv_has_rows($checkStmt)) {
        exit("This skill is already added.");
    }

    $sql = "INSERT INTO dbo.Freelancer_Skill
            (FreelancerID, SkillID, ExperienceYears)
            VALUES (?, ?, ?)";

    $params = array($id, $skillid, $experience);

    $stmt = sqlsrv_query($conn, $sql, $params);

    if ($stmt === false) {
        exit("Unable to add skill.");
    }

    header("Location: skills.php");
    exit();

} else {

    header("Location: skills.php");
    exit();
}
?>