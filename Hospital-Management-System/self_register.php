<?php
header('Content-Type: application/json');
require 'db_connect.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $patient_name = $conn->real_escape_string($_POST['fullName']);
    $age = (int)$_POST['pAge'];
    $disease = $conn->real_escape_string($_POST['pReason']);

    // Insert new patient with NULL bed and NULL doctor as they are just self-registering
    // Note: If fields like phone/email were added to Database, they would be handled here!
    $sql = "INSERT INTO Patients (patient_name, age, disease) 
            VALUES ('$patient_name', $age, '$disease')";
    
    if($conn->query($sql)) {
        echo json_encode(["status" => "success"]);
    } else {
        echo json_encode(["status" => "error", "message" => $conn->error]);
    }
}
$conn->close();
?>
