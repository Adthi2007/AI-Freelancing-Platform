
<?php

require_once "db.php";

// Check whether the form was submitted
if ($_SERVER["REQUEST_METHOD"] !== "POST") {
    exit("Please open Review Proposals and select an action.");
}

// Get submitted values safely
$proposalID = isset($_POST["ProposalID"])
    ? (int) $_POST["ProposalID"]
    : 0;

$action = $_POST["Action"] ?? "";

// Validate submitted values
if ($proposalID <= 0 || !in_array($action, ["accept", "reject"], true)) {
    exit("Invalid proposal request.");
}

// Get proposal details
$sql = "
    SELECT ProjectID, FreelancerID, Status
    FROM dbo.Proposal
    WHERE ProposalID = ?
";

$result = sqlsrv_query($conn, $sql, [$proposalID]);

if ($result === false) {
    die("<pre>" . print_r(sqlsrv_errors(), true) . "</pre>");
}

$proposal = sqlsrv_fetch_array($result, SQLSRV_FETCH_ASSOC);

if (!$proposal) {
    exit("Proposal not found.");
}

$projectID = $proposal["ProjectID"];
$freelancerID = $proposal["FreelancerID"];
$status = $proposal["Status"];

// ACCEPT PROPOSAL
if ($action === "accept") {

    // Check whether proposal is already assigned
    $checkSQL = "
        SELECT AssignmentID
        FROM dbo.Project_Assignment
        WHERE ProposalID = ? OR ProjectID = ?
    ";

    $checkResult = sqlsrv_query(
        $conn,
        $checkSQL,
        [$proposalID, $projectID]
    );

    if ($checkResult === false) {
        die("<pre>" . print_r(sqlsrv_errors(), true) . "</pre>");
    }

    if (sqlsrv_fetch_array($checkResult, SQLSRV_FETCH_ASSOC)) {
        echo "<h2>This project is already assigned!</h2>";
        echo '<a href="review_proposals.php">Back to Review Proposals</a>';
        exit;
    }

    if ($status !== "Pending") {
        echo "<h2>This proposal has already been processed.</h2>";
        echo '<a href="review_proposals.php">Back to Review Proposals</a>';
        exit;
    }

    // Start transaction
    if (!sqlsrv_begin_transaction($conn)) {
        die("Could not start database transaction.");
    }

    // Insert assignment
    $insertSQL = "
        INSERT INTO dbo.Project_Assignment
        (ProposalID, ProjectID, FreelancerID)
        VALUES (?, ?, ?)
    ";

    $insertResult = sqlsrv_query(
        $conn,
        $insertSQL,
        [$proposalID, $projectID, $freelancerID]
    );

    if ($insertResult === false) {
        sqlsrv_rollback($conn);

        echo "<h2>Assignment failed!</h2>";
        echo "<pre>" . print_r(sqlsrv_errors(), true) . "</pre>";
        echo '<a href="review_proposals.php">Back to Review Proposals</a>';
        exit;
    }

    // Update proposal status
    $updateSQL = "
        UPDATE dbo.Proposal
        SET Status = 'Accepted'
        WHERE ProposalID = ?
    ";

    $updateResult = sqlsrv_query(
        $conn,
        $updateSQL,
        [$proposalID]
    );

    // Update project status
    $projectSQL = "
        UPDATE dbo.Project
        SET ProjectStatus = 'In Progress'
        WHERE ProjectID = ?
    ";

    $projectResult = sqlsrv_query(
        $conn,
        $projectSQL,
        [$projectID]
    );

    if ($updateResult === false || $projectResult === false) {
        sqlsrv_rollback($conn);

        echo "<h2>Assignment failed!</h2>";
        echo "<pre>" . print_r(sqlsrv_errors(), true) . "</pre>";
        echo '<a href="review_proposals.php">Back to Review Proposals</a>';
        exit;
    }

    // Save changes
    sqlsrv_commit($conn);

    echo "<h2>Freelancer assigned successfully!</h2>";
    echo "<p>Proposal accepted and project assigned.</p>";
    echo '<a href="review_proposals.php">Back to Review Proposals</a>';

}

// REJECT PROPOSAL
elseif ($action === "reject") {

    if ($status !== "Pending") {
        echo "<h2>This proposal has already been processed.</h2>";
        echo '<a href="review_proposals.php">Back to Review Proposals</a>';
        exit;
    }

    $rejectSQL = "
        UPDATE dbo.Proposal
        SET Status = 'Rejected'
        WHERE ProposalID = ?
        AND Status = 'Pending'
    ";

    $rejectResult = sqlsrv_query(
        $conn,
        $rejectSQL,
        [$proposalID]
    );

    if ($rejectResult) {
        echo "<h2>Proposal rejected successfully!</h2>";
    } else {
        echo "<h2>Rejection failed!</h2>";
        echo "<pre>" . print_r(sqlsrv_errors(), true) . "</pre>";
    }

    echo '<a href="review_proposals.php">Back to Review Proposals</a>';
}

?>
