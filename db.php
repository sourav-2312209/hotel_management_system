<?php
$host = "localhost";
$username = "root";
$password = "";
$database = "hotel_management";

$conn = mysqli_connect($host, $username, $password, $database);

if (!$conn) {
    die("Database Connection Failed: " . mysqli_connect_error());
}

// echo "Database Connected Successfully";
?>
