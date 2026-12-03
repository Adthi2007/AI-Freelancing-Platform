
<?php
session_start();

// Temporary test freelancer session
$_SESSION['FreelancerID'] = 1;
$_SESSION['FullName'] = 'Nimal Perera';

// Open Freelancer Services page
header("Location: freelancer-services.php");
exit();
?>
