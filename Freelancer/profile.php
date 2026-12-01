<?php
session_start();

if (!isset($_SESSION['FreelancerID'])) {
    header("Location: login.html");
    exit();
}

include "db.php";
require_once "csrf.php";

$id = (int) $_SESSION['FreelancerID'];

$sql = "SELECT FreelancerID, FullName, Email,
               Phone, Country, Bio,
               dbo.GetTotalSkills(FreelancerID) AS TotalSkills
        FROM dbo.Freelancer
        WHERE FreelancerID = ?";

$stmt = sqlsrv_query($conn, $sql, array($id));

if ($stmt === false) {
    exit("Unable to load profile.");
}

$freelancer = sqlsrv_fetch_array(
    $stmt,
    SQLSRV_FETCH_ASSOC
);

if (!$freelancer) {
    exit("Freelancer not found.");
}

$skillSql = "SELECT AI_Skill.SkillName,
                    Freelancer_Skill.ExperienceYears
             FROM dbo.Freelancer_Skill
             INNER JOIN dbo.AI_Skill
             ON Freelancer_Skill.SkillID = AI_Skill.SkillID
             WHERE Freelancer_Skill.FreelancerID = ?";

$skills = sqlsrv_query($conn, $skillSql, array($id));

if ($skills === false) {
    exit("Unable to load skills.");
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Freelancer Profile</title>
    <link rel="stylesheet" href="style.css?v=4">
<link rel="stylesheet" href="/AIFreelance_Final/common.css">
</head>

<body>

<h1>AI Freelancing Platform</h1>

<div class="profile">

    <h2>Freelancer Profile</h2>

    <p>
        <strong>Freelancer ID:</strong>
        <?php echo $freelancer['FreelancerID']; ?>
    </p>

    <p>
        <strong>Full Name:</strong>
        <?php echo htmlspecialchars($freelancer['FullName']); ?>
    </p>

    <p>
        <strong>Email:</strong>
        <?php echo htmlspecialchars($freelancer['Email']); ?>
    </p>

    <p>
        <strong>Phone:</strong>
        <?php echo htmlspecialchars($freelancer['Phone'] ?? ''); ?>
    </p>

    <p>
        <strong>Country:</strong>
        <?php echo htmlspecialchars($freelancer['Country'] ?? ''); ?>
    </p>

    <p>
        <strong>Bio:</strong>
        <?php echo htmlspecialchars($freelancer['Bio'] ?? ''); ?>
    </p>

    <p>
        <strong>Total Skills:</strong>
        <?php echo $freelancer['TotalSkills']; ?>
    </p>

    <h2>My Skills</h2>

    <?php while ($row = sqlsrv_fetch_array($skills, SQLSRV_FETCH_ASSOC)) { ?>

        <p>
            <?php echo htmlspecialchars($row['SkillName']); ?>
            -
            <?php echo htmlspecialchars((string) $row['ExperienceYears']); ?>
            years
        </p>

    <?php } ?>

    <div class="profile-buttons">

        <a href="edit_profile.php">Edit Profile</a>

        <a href="skills.php">Manage Skills</a>

        <form action="logout.php" method="POST"
              class="logout-form">

            <input type="hidden" name="csrf_token"
                   value="<?php echo htmlspecialchars($_SESSION['csrf_token']); ?>">

            <button type="submit" class="logout-btn">
                Logout
            </button>

        </form>

    </div>

</div>

</body>
</html>