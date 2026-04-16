<?php
header('Content-Type: application/json');
require 'db_connect.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $patient_name = $conn->real_escape_string($_POST['pName']);
    $age = (int)$_POST['pAge'];
    $disease = $conn->real_escape_string($_POST['pDisease']);
    $doctor_id = (int)$_POST['doctorAssign'];
    $bed_id = $conn->real_escape_string($_POST['bedAssign']);

    // 1. Insert patient
    $sql = "INSERT INTO Patients (patient_name, age, disease, doctor_id, bed_id) 
            VALUES ('$patient_name', $age, '$disease', $doctor_id, '$bed_id')";
    
    if($conn->query($sql)) {
        // 2. Mark the selected bed as Occupied in database
        $update_bed = "UPDATE Beds SET status = 'Occupied' WHERE bed_id = '$bed_id'";
        $conn->query($update_bed);

        echo json_encode(["status" => "success"]);
    } else {
        echo json_encode(["status" => "error", "message" => $conn->error]);
    }
}
$conn->close();
?>
