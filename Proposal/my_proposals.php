
<?php

require_once "db.php";

$freelancerID = 1;

$sql = "SELECT
    p.ProposalID,
    pr.ProjectTitle,
    p.ProposedBudget,
    p.Status,
    p.SubmittedDate

FROM dbo.Proposal p

INNER JOIN dbo.Project pr

ON p.ProjectID = pr.ProjectID

WHERE p.FreelancerID = ?";

$result = sqlsrv_query(
    $conn,
    $sql,
    [$freelancerID]
);

if ($result === false) {
    die("Error loading proposals.");
}

?>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>My Proposals</title>

    <!-- Connect CSS file -->
    <link rel="stylesheet" href="style.css">

<link rel="stylesheet" href="/AIFreelance_Final/common.css">
</head>

<body>

    <h1>My Proposals</h1>

    <table>

        <tr>
            <th>Proposal ID</th>
            <th>Project</th>
            <th>Budget (LKR)</th>
            <th>Status</th>
            <th>Submitted Date</th>
        </tr>

        <?php

        $found = false;

        while ($row = sqlsrv_fetch_array(
            $result,
            SQLSRV_FETCH_ASSOC
        )) {

            $found = true;

        ?>

        <tr>

            <td>
                <?= htmlspecialchars($row["ProposalID"]) ?>
            </td>

            <td>
                <?= htmlspecialchars($row["ProjectTitle"]) ?>
            </td>

            <td>
                <?= number_format((float)$row["ProposedBudget"], 2) ?>
            </td>

            <td>
                <?= htmlspecialchars($row["Status"]) ?>
            </td>

            <td>
                <?= $row["SubmittedDate"] instanceof DateTime
                    ? htmlspecialchars($row["SubmittedDate"]->format("Y-m-d"))
                    : htmlspecialchars($row["SubmittedDate"]) ?>
            </td>

        </tr>

        <?php } ?>

        <?php if (!$found) { ?>

            <tr>
                <td colspan="5">
                    No proposals found.
                </td>
            </tr>

        <?php } ?>

    </table>

</body>
</html>
