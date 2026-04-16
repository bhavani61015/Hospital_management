<?php
header('Content-Type: application/json');
require 'db_connect.php';

// Prepare SQL query linking patients to doctor and bed
$sql = "SELECT p.patient_id, p.patient_name, p.age, p.disease, d.doctor_name, b.bed_id 
        FROM Patients p 
        LEFT JOIN Doctors d ON p.doctor_id = d.doctor_id 
        LEFT JOIN Beds b ON p.bed_id = b.bed_id 
        ORDER BY p.patient_id DESC"; // Show newest first

$result = $conn->query($sql);
$patients = array();

if ($result && $result->num_rows > 0) {
    while($row = $result->fetch_assoc()) {
        $patients[] = $row;
    }
}

echo json_encode($patients);
$conn->close();
?>
