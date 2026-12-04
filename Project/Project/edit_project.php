
<?php
include "db.php";

$id = (int)($_GET['id'] ?? 0);

if ($id <= 0) {
    die("Invalid Project ID");
}

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $sql = "UPDATE Project SET
            ProjectTitle = ?,
            ProjectDescription = ?,
            Budget = ?,
            Deadline = ?,
            ProjectStatus = ?
            WHERE ProjectID = ?";

    $params = [
        $_POST['ProjectTitle'],
        $_POST['ProjectDescription'],
        $_POST['Budget'],
        $_POST['Deadline'],
        $_POST['ProjectStatus'],
        $id
    ];

    $result = sqlsrv_query($conn, $sql, $params);

    if ($result) {
        header("Location: browse_projects.php");
        exit;
    } else {
        die(print_r(sqlsrv_errors(), true));
    }
}

$sql = "SELECT * FROM Project WHERE ProjectID = ?";
$result = sqlsrv_query($conn, $sql, [$id]);

$project = sqlsrv_fetch_array($result, SQLSRV_FETCH_ASSOC);

if (!$project) {
    die("Project not found");
}

?>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Project</title>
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

<main class="form-container">

    <div class="page-heading">
        <h1>Edit Project</h1>
        <p>Update your project information.</p>
    </div>

    <form class="project-form" method="POST">

        <label>Project Title</label>
        <input type="text" name="ProjectTitle"
        value="<?= htmlspecialchars($project['ProjectTitle']) ?>"
        required>

        <label>Project Description</label>
        <textarea name="ProjectDescription" rows="5" required><?= htmlspecialchars($project['ProjectDescription']) ?></textarea>

        <label>Budget (LKR)</label>
        <input type="number" name="Budget" step="0.01"
        value="<?= $project['Budget'] ?>" required>

        <label>Deadline</label>
        <input type="date" name="Deadline"
        value="<?= $project['Deadline']->format('Y-m-d') ?>"
        required>

        <label>Project Status</label>
        <select name="ProjectStatus">
            <?php foreach (['Open', 'In Progress', 'Completed'] as $status) { ?>
                <option value="<?= $status ?>"
                <?= $project['ProjectStatus'] == $status ? 'selected' : '' ?>>
                    <?= $status ?>
                </option>
            <?php } ?>
        </select>

        <button type="submit" class="primary-btn">
            Save Changes
        </button>

        <a href="browse_projects.php">Cancel</a>

    </form>

</main>

</body>
</html>
