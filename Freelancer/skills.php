<?php
session_start();

if (!isset($_SESSION['FreelancerID'])) {
    header("Location: login.html");
    exit();
}

include "db.php";
require_once "csrf.php";

$id = (int) $_SESSION['FreelancerID'];

$sql = "SELECT SkillID, SkillName
        FROM dbo.AI_Skill
        WHERE SkillID NOT IN (
            SELECT SkillID
            FROM dbo.Freelancer_Skill
            WHERE FreelancerID = ?
        )";

$availableSkills = sqlsrv_query($conn, $sql, array($id));

$skillSql = "SELECT AI_Skill.SkillID AS SkillID,
             AI_Skill.SkillName,
             Freelancer_Skill.ExperienceYears
             FROM dbo.Freelancer_Skill
             INNER JOIN dbo.AI_Skill
             ON Freelancer_Skill.SkillID = AI_Skill.SkillID
             WHERE Freelancer_Skill.FreelancerID = ?";

$currentSkills = sqlsrv_query($conn, $skillSql, array($id));

if ($availableSkills === false || $currentSkills === false) {
    exit("Unable to load skills.");
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Skills</title>
    <link rel="stylesheet" href="style.css?v=3">
<link rel="stylesheet" href="/AIFreelance_Final/common.css">
</head>

<body>

<h1>AI Freelancing Platform</h1>

<form action="add_skill.php" method="POST">

    <h2>Add New Skill</h2>

    <input type="hidden" name="csrf_token"
           value="<?php echo htmlspecialchars($_SESSION['csrf_token']); ?>">

    <label>Select Skill</label>

    <select name="skillid" required>

        <option value="">Select a Skill</option>

        <?php while ($row = sqlsrv_fetch_array($availableSkills, SQLSRV_FETCH_ASSOC)) { ?>

            <option value="<?php echo (int) $row['SkillID']; ?>">
                <?php echo htmlspecialchars($row['SkillName']); ?>
            </option>

        <?php } ?>

    </select>

    <label>Experience Years</label>

    <input type="number" name="experience" min="0" required>

    <button type="submit">Add Skill</button>

</form>

<div class="profile">

    <h2>My Skills</h2>

    <?php while ($row = sqlsrv_fetch_array($currentSkills, SQLSRV_FETCH_ASSOC)) { ?>

        <div class="skill-row">

            <span>
                <?php echo htmlspecialchars($row['SkillName']); ?>
                -
                <?php echo htmlspecialchars((string) $row['ExperienceYears']); ?>
                years
            </span>

            <form action="remove_skill.php" method="POST">

                <input type="hidden" name="csrf_token"
                       value="<?php echo htmlspecialchars($_SESSION['csrf_token']); ?>">

                <input type="hidden" name="skillid"
                       value="<?php echo (int) $row['SkillID']; ?>">

                <button type="submit" class="remove-btn">
                    Remove Skill
                </button>

            </form>

        </div>

    <?php } ?>

    <a href="profile.php">Back to Profile</a>

</div>

</body>
</html>