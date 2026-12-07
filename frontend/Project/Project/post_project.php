<?php
include "db.php";

$message = "";
$messageType = "";

$clients = sqlsrv_query($conn, "SELECT ClientID FROM Client ORDER BY ClientID");
$skills = sqlsrv_query($conn, "SELECT SkillID FROM AI_Skill ORDER BY SkillID");

if ($clients === false || $skills === false) {
    die("Could not load Client or AI_Skill records: " . print_r(sqlsrv_errors(), true));
}

if ($_SERVER["REQUEST_METHOD"] === "POST") {
    $clientID = (int)($_POST["ClientID"] ?? 0);
    $title = trim($_POST["ProjectTitle"] ?? "");
    $description = trim($_POST["ProjectDescription"] ?? "");
    $budget = (float)($_POST["Budget"] ?? 0);
    $deadline = $_POST["Deadline"] ?? "";
    $status = $_POST["ProjectStatus"] ?? "Open";
    $skillIDs = $_POST["SkillID"] ?? [];
    $requiredLevel = $_POST["RequiredLevel"] ?? "Beginner";

    $allowedStatuses = ["Open", "In Progress", "Completed"];
    $allowedLevels = ["Beginner", "Intermediate", "Advanced"];

    if ($clientID <= 0 || $title === "" || $description === "" ||
        $budget <= 0 || $deadline === "") {
        $message = "Please complete all required project fields.";
        $messageType = "error";
    } elseif (!in_array($status, $allowedStatuses, true) ||
              !in_array($requiredLevel, $allowedLevels, true)) {
        $message = "Please select valid status and skill level values.";
        $messageType = "error";
    } else {
        if (!is_array($skillIDs)) {
            $skillIDs = [];
        }

        sqlsrv_begin_transaction($conn);

        $insertProject = "INSERT INTO Project
            (ClientID, ProjectTitle, ProjectDescription, Budget, Deadline, ProjectStatus)
            OUTPUT INSERTED.ProjectID
            VALUES (?, ?, ?, ?, ?, ?)";

        $projectParams = [$clientID, $title, $description, $budget, $deadline, $status];
        $projectResult = sqlsrv_query($conn, $insertProject, $projectParams);

        if ($projectResult !== false) {
            $newProject = sqlsrv_fetch_array($projectResult, SQLSRV_FETCH_ASSOC);
            $newProjectID = (int)$newProject["ProjectID"];
            $requirementsOK = true;

            $insertRequirement = "INSERT INTO Project_Requirement
                (ProjectID, SkillID, RequiredLevel, Description)
                VALUES (?, ?, ?, ?)";

            foreach ($skillIDs as $skillIDValue) {
                $skillID = (int)$skillIDValue;
                if ($skillID <= 0) {
                    continue;
                }

                $requirementDescription = "Required skill for " . $title;
                $requirementParams = [
                    $newProjectID, $skillID, $requiredLevel, $requirementDescription
                ];

                if (sqlsrv_query($conn, $insertRequirement, $requirementParams) === false) {
                    $requirementsOK = false;
                    break;
                }
            }

            if ($requirementsOK) {
                sqlsrv_commit($conn);
                header("Location: project_details.php?id=" . $newProjectID);
                exit;
            }
        }

        sqlsrv_rollback($conn);
        $message = "Could not save the project. Check that the Client ID and Skill IDs exist. " .
                   print_r(sqlsrv_errors(), true);
        $messageType = "error";
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Post a Project | AI Freelance</title>
    <link rel="stylesheet" href="style.css">
<link rel="stylesheet" href="/AIFreelance_Final/common.css">
</head>
<body>

<header class="navbar">
    <h2>AI Freelance</h2>
    <nav>
        <a href="browse_projects.php">Browse Projects</a>
        <a href="post_project.php" class="active">Post a Project</a>
    </nav>
</header>

<main class="form-container">
    <div class="page-heading">
        <h1>Post a New Project</h1>
        <p>Tell us about your project and find the right AI talent.</p>
    </div>

    <?php if ($message !== "") { ?>
        <p><?= htmlspecialchars($message, ENT_QUOTES, "UTF-8") ?></p>
    <?php } ?>

    <form class="project-form" method="POST" action="post_project.php">
        <div class="form-section">
            <h3>Project Information</h3>

            <label>Client ID</label>
            <select name="ClientID" required>
                <option value="">Select Client ID</option>
                <?php while ($client = sqlsrv_fetch_array($clients, SQLSRV_FETCH_ASSOC)) { ?>
                    <option value="<?= (int)$client["ClientID"] ?>">
                        Client <?= (int)$client["ClientID"] ?>
                    </option>
                <?php } ?>
            </select>

            <label>Project Title</label>
            <input type="text" name="ProjectTitle"
                   placeholder="e.g. AI Chatbot Development" required>

            <label>Project Description</label>
            <textarea name="ProjectDescription" rows="5"
                placeholder="Describe your project, goals and expectations..."
                required></textarea>
        </div>

        <div class="form-section">
            <h3>Project Budget &amp; Deadline</h3>
            <div class="form-row">
                <div>
                    <label>Budget (LKR)</label>
                    <input type="number" name="Budget" placeholder="50000"
                           min="1" step="0.01" required>
                </div>
                <div>
                    <label>Deadline</label>
                    <input type="date" name="Deadline" required>
                </div>
            </div>

            <label>Project Status</label>
            <select name="ProjectStatus" required>
                <option value="Open">Open</option>
                <option value="In Progress">In Progress</option>
                <option value="Completed">Completed</option>
            </select>
        </div>

        <div class="form-section">
            <h3>Required AI Skills</h3>
            <p class="helper-text">
                Select skill IDs that already exist in your AI_Skill table.
            </p>

            <div class="skills-grid">
                <?php while ($skill = sqlsrv_fetch_array($skills, SQLSRV_FETCH_ASSOC)) { ?>
                    <label class="skill-option">
                        <input type="checkbox" name="SkillID[]"
                               value="<?= (int)$skill["SkillID"] ?>">
                        Skill ID <?= (int)$skill["SkillID"] ?>
                    </label>
                <?php } ?>
            </div>

            <label>Required Skill Level (applies to selected skills)</label>
            <select name="RequiredLevel">
                <option value="Beginner">Beginner</option>
                <option value="Intermediate">Intermediate</option>
                <option value="Advanced">Advanced</option>
            </select>
        </div>

        <button type="submit" class="primary-btn">Publish Project</button>
    </form>
</main>

</body>
</html>
