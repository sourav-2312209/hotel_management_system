
<?php
include "db.php";

if (isset($_POST['delete'])) {

    $roomID = $_POST['Room_ID'];

    $sql = "DELETE FROM room WHERE Room_ID = ?";

    $stmt = mysqli_prepare($conn, $sql);

    mysqli_stmt_bind_param($stmt, "s", $roomID);

    if (mysqli_stmt_execute($stmt)) {

        mysqli_stmt_close($stmt);
        header("Location: view.php");
        exit();

    } else {
        echo "Error: " . mysqli_stmt_error($stmt);
    }

    mysqli_stmt_close($stmt);

} else {
    echo "Invalid Request!";
}
?>
