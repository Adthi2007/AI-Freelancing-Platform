
<?php
include "db.php";

if ($_SERVER["REQUEST_METHOD"] == "POST") {

    $id = (int)$_POST['ProjectID'];

    // Delete project requirements first
    $sql1 = "DELETE FROM Project_Requirement WHERE ProjectID = ?";
    $result1 = sqlsrv_query($conn, $sql1, [$id]);

    if ($result1 === false) {
        die(print_r(sqlsrv_errors(), true));
    }

    // Delete the project
    $sql2 = "DELETE FROM Project WHERE ProjectID = ?";
    $result2 = sqlsrv_query($conn, $sql2, [$id]);

    if ($result2) {
        header("Location: browse_projects.php");
        exit;
    } else {
        die(print_r(sqlsrv_errors(), true));
    }

} else {
    echo "Invalid request!";
}
?>
