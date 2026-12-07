
<?php
include "db.php";

$search = trim($_GET["search"] ?? "");

$sql = "SELECT ProjectID, ProjectTitle, ProjectDescription, Budget,
               Deadline, ProjectStatus
        FROM Project
        WHERE (? = '' OR ProjectTitle LIKE ? OR ProjectDescription LIKE ?)
        ORDER BY ProjectID DESC";

$searchLike = "%" . $search . "%";
$params = [$search, $searchLike, $searchLike];

$result = sqlsrv_query($conn, $sql, $params);

if ($result === false) {
    die("Could not load projects: " . print_r(sqlsrv_errors(), true));
}

function e($value) {
    return htmlspecialchars((string)($value ?? ""), ENT_QUOTES, "UTF-8");
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Browse Projects | AI Freelance</title>

    <link rel="stylesheet" href="style.css">
<link rel="stylesheet" href="/AIFreelance_Final/common.css">
</head>

<body>

<header class="navbar">

    <h2>AI Freelance</h2>

    <nav>
        <a href="browse_projects.php" class="active">Browse Projects</a>
        <a href="post_project.php">Post a Project</a>
    </nav>

</header>


<main class="content-container">

    <div class="page-heading">

        <h1>Explore Projects</h1>

        <p>Discover exciting AI projects and opportunities.</p>

    </div>


    <!-- Search Projects -->

    <form class="search-panel" method="GET" action="browse_projects.php">

        <input
            type="text"
            name="search"
            placeholder="Search projects..."
            value="<?= e($search) ?>"
        >

        <button type="submit" class="primary-btn">Search</button>

        <a href="browse_projects.php">Clear</a>

    </form>


    <div class="section-heading">

        <h2>Available Projects</h2>

        <span>Projects loaded from the database</span>

    </div>


    <!-- Project Cards -->

    <div class="project-grid">

        <?php

        $hasProjects = false;

        while ($project = sqlsrv_fetch_array($result, SQLSRV_FETCH_ASSOC)) {

            $hasProjects = true;

            $deadline = $project["Deadline"] instanceof DateTime
                ? $project["Deadline"]->format("d M Y")
                : $project["Deadline"];

        ?>

        <div class="project-card">

            <div class="card-top">

                <span class="status">
                    <?= e($project["ProjectStatus"]) ?>
                </span>

                <span class="project-category">
                    AI Project
                </span>

            </div>


            <h3>
                <?= e($project["ProjectTitle"]) ?>
            </h3>


            <p>
                <?= nl2br(e($project["ProjectDescription"])) ?>
            </p>


            <!-- Project Budget and Deadline -->

            <div class="project-info">

                <div>

                    <small>Budget</small>

                    <strong>
                        LKR <?= number_format((float)$project["Budget"], 2) ?>
                    </strong>

                </div>


                <div>

                    <small>Deadline</small>

                    <strong>
                        <?= e($deadline) ?>
                    </strong>

                </div>

            </div>


            <!-- View, Edit and Delete Buttons -->

            <div class="project-actions">

                <a
                    href="project_details.php?id=<?= (int)$project["ProjectID"] ?>"
                    class="view-btn"
                >
                    View Details
                </a>


                <a
                    href="edit_project.php?id=<?= (int)$project["ProjectID"] ?>"
                    class="edit-btn"
                >
                    Edit
                </a>


                <form
                    method="POST"
                    action="delete_project.php"
                    onsubmit="return confirm('Are you sure you want to delete this project?')"
                >

                    <input
                        type="hidden"
                        name="ProjectID"
                        value="<?= (int)$project["ProjectID"] ?>"
                    >

                    <button type="submit" class="delete-btn">
                        Delete
                    </button>

                </form>

            </div>

        </div>


        <?php
        }

        if (!$hasProjects) {

            echo '<p>No projects found.</p>';

        }

        ?>

    </div>

</main>

</body>
</html>

