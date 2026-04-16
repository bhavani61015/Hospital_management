<?php
// Database configuration
$host = "localhost";
$user = "root";       // Default XAMPP username
$password = "";       // Default XAMPP password is empty
$dbname = "hospital_management"; // Name of the database we created in database.sql

// Create connection
$conn = new mysqli($host, $user, $password, $dbname);

// Check connection
if ($conn->connect_error) {
    die(json_encode(["status" => "error", "message" => "Connection failed: " . $conn->connect_error]));
}
?>
