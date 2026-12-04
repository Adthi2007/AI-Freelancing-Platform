<?php
include "db.php";

$projectID = (int)($_GET["id"] ?? 0);

if ($projectID <= 0) {
    die("Please select a valid project.");
}

$sql = "SELECT ProjectID, ClientID, ProjectTitle, ProjectDescription,
               Budget, Deadline, ProjectStatus, CreatedDate
        FROM Project
        WHERE ProjectID = ?";

$result = sqlsrv_query($conn, $sql, [$projectID]);

if ($result === false) {
    die("Could not load project: " . print_r(sqlsrv_errors(), true));
}

$project = sqlsrv_fetch_array($result, SQLSRV_FETCH_ASSOC);

if (!$project) {
    die("Project not found.");
}

$requirementsSQL = "SELECT RequirementID, SkillID, RequiredLevel, Description
                    FROM Project_Requirement
                    WHERE ProjectID = ?
                    ORDER BY RequirementID";

$requirementsResult = sqlsrv_query($conn, $requirementsSQL, [$projectID]);

if ($requirementsResult === false) {
    die("Could not load requirements: " . print_r(sqlsrv_errors(), true));
}

function e($value) {
    return htmlspecialchars((string)($value ?? ""), ENT_QUOTES, "UTF-8");
}

$deadline = $project["Deadline"] instanceof DateTime
    ? $project["Deadline"]->format("d F Y")
    : $project["Deadline"];

$postedDate = $project["CreatedDate"] instanceof DateTime
    ? $project["CreatedDate"]->format("d F Y")
    : "";
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Project Details | AI Freelance</title>
    <link rel="stylesheet" href="style.css">
<link rel="stylesheet" href="/AIFreelance_Final/common.css">
</head>
<body>

<header class="navbar">
    <h2>AI Freelance</h2>
    <nav>
        <a href="browse_projects.php">Browse Projects</a>
        <a href="post_project.php">Post a Project</a>
    </nav>
</header>

<main class="details-container">
    <a href="browse_projects.php" class="back-link">&larr; Back to Projects</a>

    <div class="details-card">
        <div class="details-header">
            <span class="status"><?= e($project["ProjectStatus"]) ?></span>
            <span class="project-category">AI Project</span>
        </div>

        <h1><?= e($project["ProjectTitle"]) ?></h1>

        <?php if ($postedDate !== "") { ?>
            <p class="posted-date">Posted on <?= e($postedDate) ?></p>
        <?php } ?>

        <hr>

        <h3>Project Description</h3>
        <p class="description"><?= nl2br(e($project["ProjectDescription"])) ?></p>

        <h3>Required Skills</h3>
        <div class="skill-tags">
            <?php
            $hasRequirements = false;
            while ($requirement = sqlsrv_fetch_array($requirementsResult, SQLSRV_FETCH_ASSOC)) {
                $hasRequirements = true;
            ?>
                <span>
                    Skill ID <?= (int)$requirement["SkillID"] ?>
                    (<?= e($requirement["RequiredLevel"]) ?>)
                </span>
            <?php
            }
            if (!$hasRequirements) {
                echo "<p>No skill requirements have been added.</p>";
            }
            ?>
        </div>

        <div class="details-info">
            <div class="info-box">
                <small>Project Budget</small>
                <h2>LKR <?= number_format((float)$project["Budget"], 2) ?></h2>
            </div>

            <div class="info-box">
                <small>Project Deadline</small>
                <h2><?= e($deadline) ?></h2>
            </div>

            <div class="info-box">
                <small>Project Status</small>
                <h2><?= e($project["ProjectStatus"]) ?></h2>
            </div>
        </div>
    </div>
</main>

</body>
</html>
