<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "lab10_webapi";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

header('Content-Type: application/json');
?>
