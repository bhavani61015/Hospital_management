// Wait for the DOM to fully load
document.addEventListener('DOMContentLoaded', function () {

    // 1. Logic for the 'Admit New Patient' form in patients.html
    const addPatientForm = document.getElementById('addPatientForm');
    if (addPatientForm) {
        addPatientForm.addEventListener('submit', async function (event) {
            event.preventDefault(); // Prevent page reload

            // Collect form data to send to PHP
            const formData = new FormData();
            formData.append('pName', document.getElementById('pName').value);
            formData.append('pAge', document.getElementById('pAge').value);
            formData.append('pDisease', document.getElementById('pDisease').value);
            formData.append('doctorAssign', document.getElementById('doctorAssign').value);
            formData.append('bedAssign', document.getElementById('bedAssign').value);

            try {
                // Send data to PHP script
                const response = await fetch('add_patient.php', {
                    method: 'POST',
                    body: formData
                });
                const result = await response.json();

                if (result.status === "success") {
                    alert('Patient added to database successfully!');
                    addPatientForm.reset(); 
                    
                    // Reload table automatically!
                    if (typeof loadPatients === "function") {
                        loadPatients();
                    }
                } else {
                    alert('Error adding patient: ' + result.message);
                }
            } catch (error) {
                console.error("Fetch error: ", error);
                alert("Failed to connect to database. Make sure Apache and MySQL are running in XAMPP!");
            }
        });
    }

    // 2. Logic for the 'Patient Self-Registration' form in register.html
    const selfRegisterForm = document.getElementById('selfRegisterForm');
    if (selfRegisterForm) {
        selfRegisterForm.addEventListener('submit', async function (event) {
            event.preventDefault(); // Prevent page reload

            const formData = new FormData();
            formData.append('fullName', document.getElementById('fullName').value);
            formData.append('pAge', document.getElementById('pAge').value);
            formData.append('pReason', document.getElementById('pReason').value);

            try {
                const response = await fetch('self_register.php', {
                    method: 'POST',
                    body: formData
                });
                const result = await response.json();

                if (result.status === "success") {
                    alert('Registration Successful! We will contact you shortly.');
                    selfRegisterForm.reset(); 
                }
            } catch (error) {
                console.error("Fetch error: ", error);
                alert("Failed to connect to database!");
            }
        });
    }

});




async function loadPatients() {
    try {
        const response = await fetch("get_patients.php");
        const patients = await response.json();

        const tableBody = document.getElementById("patientTableBody");
        if (!tableBody) return; // Exit if not on patients.html
        
        tableBody.innerHTML = "";

        patients.forEach(patient => {
            // Because our query uses an OUTER JOIN with Doctors and Beds, 
            // if doctor_name or bed_id are null (like from self-registration), handle it cleanly.
            const doctor = patient.doctor_name ? patient.doctor_name : "<em>Not Assigned</em>";
            const bed = patient.bed_id ? patient.bed_id : "<em>Not Assigned</em>";

            tableBody.innerHTML += `
            <tr>
                <td>P-${patient.patient_id}</td>
                <td>${patient.patient_name}</td>
                <td>${patient.age}</td>
                <td>${patient.disease}</td>
                <td>${doctor}</td>
                <td>${bed}</td>
            </tr>`;
        });
    } catch (e) {
        console.error("Error fetching patients list: ", e);
    }
}

// Load patients automatically when script runs!
loadPatients();