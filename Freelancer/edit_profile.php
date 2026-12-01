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
        Phone, Country, Bio
        FROM dbo.Freelancer
        WHERE FreelancerID = ?";

$stmt = sqlsrv_query($conn, $sql, array($id));

if ($stmt === false) {
    exit("Unable to load profile.");
}

$freelancer = sqlsrv_fetch_array(
    $stmt, SQLSRV_FETCH_ASSOC
);

if (!$freelancer) {
    exit("Freelancer not found.");
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Freelancer Profile</title>
    <link rel="stylesheet" href="style.css?v=2">
<link rel="stylesheet" href="/AIFreelance_Final/common.css">
</head>

<body>

<h1>AI Freelancing Platform</h1>

<form action="update_profile.php" method="POST">

<input type="hidden" name="csrf_token"
       value="<?php echo htmlspecialchars($_SESSION['csrf_token']); ?>">

    <h2>Edit Freelancer Profile</h2>

    <input type="hidden" name="id"
           value="<?php echo $id; ?>">

    <label>Full Name</label>
    <input type="text" name="fullname"
           value="<?php echo htmlspecialchars($freelancer['FullName']); ?>"
           required>

    <label>Email</label>
    <input type="email" name="email"
           value="<?php echo htmlspecialchars($freelancer['Email']); ?>"
           required>

    <label>Phone</label>
    <input type="text" name="phone"
           value="<?php echo htmlspecialchars($freelancer['Phone'] ?? ''); ?>">

    <label>Country</label>
    <input type="text" name="country"
           value="<?php echo htmlspecialchars($freelancer['Country'] ?? ''); ?>">

    <label>Bio</label>
    <textarea name="bio"><?php echo htmlspecialchars($freelancer['Bio'] ?? ''); ?></textarea>

    <button type="submit">Save Changes</button>

    <p>
        <a href="profile.php">Back to Profile</a>
    </p>

</form>

</body>
</html>