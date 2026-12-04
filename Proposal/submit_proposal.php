

<?php

require_once "db.php";

$message = "";
$messageType = "";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $freelancerID = (int)($_POST["FreelancerID"] ?? 0);
    $projectID = (int)($_POST["ProjectID"] ?? 0);
    $budget = (float)($_POST["ProposedBudget"] ?? 0);
    $coverLetter = trim($_POST["CoverLetter"] ?? "");

    if ($freelancerID <= 0 || $projectID <= 0 ||
        $budget <= 0 || empty($coverLetter)) {

        $message = "Please fill all fields correctly.";
        $messageType = "error";

    } else {

        $sql = "INSERT INTO dbo.Proposal
        (
            ProjectID,
            FreelancerID,
            ProposedBudget,
            CoverLetter
        )
        VALUES (?, ?, ?, ?)";

        $params = [
            $projectID,
            $freelancerID,
            $budget,
            $coverLetter
        ];

        $result = sqlsrv_query($conn, $sql, $params);

        if ($result) {

            $message = "Proposal submitted successfully!";
            $messageType = "success";

        } else {

            $message = "Error! You may have already applied for this project.";
            $messageType = "error";

            error_log(print_r(sqlsrv_errors(), true));
        }
    }
}

?>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Submit Proposal</title>

    <!-- Connect CSS file -->
    <link rel="stylesheet" href="style.css">

<link rel="stylesheet" href="/AIFreelance_Final/common.css">
</head>

<body>

    <h1>Submit a Proposal</h1>

    <?php if ($message != "") { ?>

        <p class="<?php echo $messageType; ?>"
           style="text-align:center; font-weight:bold;">

            <?php echo htmlspecialchars($message); ?>

        </p>

    <?php } ?>

    <form method="POST" action="submit_proposal.php">

        <label>Freelancer</label>

        <select name="FreelancerID" required>

            <option value="">Select Freelancer</option>

            <option value="1">Nimal Perera</option>
            <option value="2">Amaya Silva</option>
            <option value="3">Sarah Smith</option>
            <option value="4">John Brown</option>
            <option value="5">Kavindi Fernando</option>
            <option value="6">David Lee</option>
            <option value="7">Emma Wilson</option>
            <option value="8">Kasun Jayasinghe</option>
            <option value="9">Olivia Taylor</option>
            <option value="10">Daniel Martin</option>

        </select>

        <label>Project</label>

        <select name="ProjectID" required>

            <option value="">Select Project</option>

            <option value="1">AI Chatbot Development</option>
            <option value="2">Website Development</option>
            <option value="3">Image Recognition System</option>
            <option value="4">Data Analysis Project</option>
            <option value="5">Mobile App Development</option>
            <option value="6">AI Resume Screening</option>
            <option value="7">E-commerce Website</option>
            <option value="8">Sentiment Analysis</option>
            <option value="9">AI Voice Assistant</option>
            <option value="10">Recommendation System</option>
            <option value="11">AI Website Assistant</option>

        </select>

        <label>Proposed Budget (LKR)</label>

        <input
            type="number"
            name="ProposedBudget"
            placeholder="Enter your budget"
            min="1"
            step="0.01"
            required
        >

        <label>Cover Letter</label>

        <textarea
            name="CoverLetter"
            rows="5"
            maxlength="1000"
            placeholder="Write your cover letter here..."
            required
        ></textarea>

        <button type="submit">
            Submit Proposal
        </button>

    </form>

</body>
</html>
