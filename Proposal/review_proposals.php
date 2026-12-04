
<?php
require_once "db.php";

$sql = "SELECT
            p.ProposalID,
            p.ProjectID,
            p.FreelancerID,
            pr.ProjectTitle,
            f.FullName AS FreelancerName,
            f.Email,
            p.ProposedBudget,
            p.CoverLetter,
            p.Status,
            p.SubmittedDate
        FROM dbo.Proposal p
        INNER JOIN dbo.Project pr
            ON p.ProjectID = pr.ProjectID
        INNER JOIN dbo.Freelancer f
            ON p.FreelancerID = f.FreelancerID
        ORDER BY p.SubmittedDate DESC";

$result = sqlsrv_query($conn, $sql);

if ($result === false) {
    die("Error loading proposals.");
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Review Proposals</title>

    <!-- Connect CSS file -->
    <link rel="stylesheet" href="style.css">
<link rel="stylesheet" href="/AIFreelance_Final/common.css">
</head>

<body>

    <h1>Review Proposals</h1>

    <div class="proposal-container">

        <?php
        $found = false;

        while ($row = sqlsrv_fetch_array($result, SQLSRV_FETCH_ASSOC)) {
            $found = true;
        ?>

            <div class="proposal-card">

                <h2>
                    Proposal #<?php echo htmlspecialchars($row["ProposalID"]); ?>
                </h2>

                <p>
                    <strong>Project:</strong>
                    <?php echo htmlspecialchars($row["ProjectTitle"]); ?>
                </p>

                <p>
                    <strong>Freelancer:</strong>
                    <?php echo htmlspecialchars($row["FreelancerName"]); ?>
                </p>

                <p>
                    <strong>Email:</strong>
                    <?php echo htmlspecialchars($row["Email"]); ?>
                </p>

                <p>
                    <strong>Proposed Budget:</strong>
                    Rs. <?php echo number_format((float)$row["ProposedBudget"], 2); ?>
                </p>

                <p>
                    <strong>Cover Letter:</strong>
                    <?php echo nl2br(htmlspecialchars($row["CoverLetter"])); ?>
                </p>

                <p>
                    <strong>Status:</strong>

                    <span class="status">
                        <?php echo htmlspecialchars($row["Status"]); ?>
                    </span>
                </p>

                <p>
                    <strong>Submitted Date:</strong>

                    <?php
                    if ($row["SubmittedDate"] instanceof DateTime) {
                        echo htmlspecialchars(
                            $row["SubmittedDate"]->format("Y-m-d")
                        );
                    }
                    ?>
                </p>

                <?php if ($row["Status"] === "Pending") { ?>

                    <form method="POST" action="proposal_action.php">

                        <input type="hidden"
                               name="ProposalID"
                               value="<?php echo htmlspecialchars($row["ProposalID"]); ?>">

                        <button type="submit"
                                name="Action"
                                value="accept"
                                class="accept-btn">

                            Accept & Assign

                        </button>

                        <button type="submit"
                                name="Action"
                                value="reject"
                                class="reject-btn">

                            Reject

                        </button>

                    </form>

                <?php } else { ?>

                    <p class="processed-message">
                        This proposal has already been processed.
                    </p>

                <?php } ?>

            </div>

        <?php } ?>

        <?php if (!$found) { ?>

            <p class="no-proposals">No proposals available.</p>

        <?php } ?>

    </div>

</body>
</html>
