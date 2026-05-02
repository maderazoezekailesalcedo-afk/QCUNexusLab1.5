<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Manage Patients</title>
    <link rel="stylesheet" href="css/styles.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        nav {
            display: flex;
            justify-content: space-around;
            background-color: #f8f9fa;
            padding: 10px;
        }

        nav div {
            margin: 0 15px;
        }

        nav a {
            text-decoration: none;
            color: #333;
            font-weight: bold;
        }

        nav a:hover {
            color: #007bff;
        }
    </style>
</head>
<body>
    <header>
        <h1>Manage Patients</h1>
        <nav>
            <div><a href="index.html"><i class="fas fa-home"></i> Home</a></div>
            <div><a href="patients.html"><i class="fas fa-user-injured"></i> Patients</a></div>
            <div><a href="doctors.html"><i class="fas fa-user-md"></i> Doctors</a></div>
            <div><a href="appointments.html"><i class="fas fa-calendar-check"></i> Appointments</a></div>
            <div><a href="billing.html"><i class="fas fa-file-invoice-dollar"></i> Billing</a></div>
            <div><a href="tests.html"><i class="fas fa-vials"></i> Tests</a></div>
            <!-- Inventory link removed as inventory page is removed -->
        </nav>
    </header>
    <main>
        <h2>Add Patient</h2>
        <form id="patientForm">
            <input type="text" id="patient_name" placeholder="Name" required />
            <input type="number" id="patient_age" placeholder="Age" required />
            <input type="text" id="patient_gender" placeholder="Gender" required />
            <input type="text" id="patient_phone" placeholder="Phone" required />
            <input type="text" id="patient_address" placeholder="Address" required />
            <button type="submit">Add Patient</button>
        </form>
        <div id="patientResultMessage"></div>
        <h2>Patient List</h2>
        <ul id="patientList"></ul>
    </main>
    <script>
        // Fetch patients list from backend API and display
        function fetchPatients() {
            const token = localStorage.getItem('token');
            if (!token) {
                // Redirect to login page if no token found
                window.location.href = 'login.html';
                return;
            }
            fetch('/api/patients', {
                headers: {
                    'Authorization': 'Bearer ' + token
                }
            })
            .then(response => {
                if (!response.ok) {
                    throw new Error('Network response was not ok: ' + response.statusText);
                }
                return response.json();
            })
            .then(data => {
                const patientList = document.getElementById('patientList');
                if (!patientList) {
                    console.error('Patient list element not found');
                    return;
                }
                patientList.innerHTML = '';
                data.forEach(patient => {
                    const li = document.createElement('li');
                    li.textContent = `${patient.Name} - ${patient.Phone} - ${patient.Address} `;
                    // Add delete button
                    const deleteButton = document.createElement('button');
                    deleteButton.textContent = 'Delete';
                    deleteButton.style.marginLeft = '10px';
                    deleteButton.addEventListener('click', () => {
                        deletePatient(patient.PatientID);
                    });
                    li.appendChild(deleteButton);
                    patientList.appendChild(li);
                });
            })
            .catch(error => {
                console.error('Error fetching patients:', error);
                const patientList = document.getElementById('patientList');
                patientList.innerHTML = '<li>Error loading patients list.</li>';
            });
        }

        // Delete patient by PatientID
        function deletePatient(patientId) {
            if (!confirm('Are you sure you want to delete this patient?')) {
                return;
            }
            const token = localStorage.getItem('token');
            fetch(`/api/patients/${patientId}`, {
                method: 'DELETE',
                headers: {
                    'Authorization': 'Bearer ' + token
                }
            })
            .then(response => {
                if (!response.ok) {
                    throw new Error('Failed to delete patient');
                }
                return response.json();
            })
            .then(data => {
                alert(data.message);
                fetchPatients(); // Refresh list
            })
            .catch(error => {
                alert('Error deleting patient: ' + error);
            });
        }

        // Call fetchPatients on page load
        document.addEventListener('DOMContentLoaded', () => {
            fetchPatients();
        });

        // Handle form submission to add patient
        document.getElementById('patientForm').addEventListener('submit', function(event) {
            event.preventDefault();

            const patientData = {
                Name: document.getElementById('patient_name').value,
                Age: document.getElementById('patient_age').value,
                Gender: document.getElementById('patient_gender').value,
                Phone: document.getElementById('patient_phone').value,
                Address: document.getElementById('patient_address').value
            };

            fetch('/api/patients', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(patientData)
            })
            .then(response => response.json())
            .then(data => {
                const resultDiv = document.getElementById('patientResultMessage');
                if (data.error) {
                    resultDiv.textContent = 'Error: ' + data.error;
                    resultDiv.style.color = 'red';
                } else {
                    resultDiv.textContent = 'Patient added successfully';
                    resultDiv.style.color = 'green';
                    fetchPatients(); // Refresh list
                    this.reset();
                }
            })
            .catch(error => {
                const resultDiv = document.getElementById('patientResultMessage');
                resultDiv.textContent = 'Error adding patient: ' + error;
                resultDiv.style.color = 'red';
            });
        });
    </script>
</body>
</html>
