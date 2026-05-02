document.addEventListener('DOMContentLoaded', function() {
    // Add event listeners for forms and other interactive elements
    document.getElementById('patientForm').addEventListener('submit', addPatient);
    document.getElementById('doctorForm').addEventListener('submit', addDoctor);
    document.getElementById('appointmentForm').addEventListener('submit', addAppointment);
    document.getElementById('billingForm').addEventListener('submit', addBilling);
    document.getElementById('testForm').addEventListener('submit', addTest);
    document.getElementById('inventoryForm').addEventListener('submit', addInventory);

    // Fetch initial data for all lists
    fetchPatients();
    fetchDoctors();
    fetchAppointments();
    fetchBilling();
    fetchTests();
    fetchInventory();

    // Set random background for the page
    const backgrounds = [
        'linear-gradient(135deg, #667eea 0%, #764ba2 100%)',
        'linear-gradient(135deg, #f6d365 0%, #fda085 100%)',
        'linear-gradient(135deg, #89f7fe 0%, #66a6ff 100%)',
        'linear-gradient(135deg, #ff9a9e 0%, #fad0c4 99%, #fad0c4 100%)',
        'linear-gradient(135deg, #a1c4fd 0%, #c2e9fb 100%)',
        'linear-gradient(135deg, #d4fc79 0%, #96e6a1 100%)',
        'linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%)',
        'linear-gradient(135deg, #fccb90 0%, #d57eeb 100%)'
    ];
    const randomBackground = backgrounds[Math.floor(Math.random() * backgrounds.length)];
    document.body.style.background = randomBackground;
    document.body.style.color = '#fff';
});

function addPatient(event) {
    event.preventDefault();
    const patientData = {
        PatientID: document.getElementById('patient_id').value,
        Name: document.getElementById('name').value,
        Age: document.getElementById('age').value,
        Gender: document.getElementById('gender').value,
        Phone: document.getElementById('phone').value,
        Address: document.getElementById('address').value
    };

    fetch('http://localhost:3000/api/patients', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify(patientData)
    })
    .then(response => response.json())
    .then(data => {
        console.log(data);
        fetchPatients(); // Refresh the patient list
        clearForm(); // Clear the form after adding
    })
    .catch(error => console.error('Error adding patient:', error));
}

function addDoctor(event) {
    event.preventDefault();
    const doctorData = {
        DoctorID: document.getElementById('doctor_id').value,
        Name: document.getElementById('doctor_name').value,
        Specialization: document.getElementById('specialization').value,
        Phone: document.getElementById('doctor_phone').value,
        Email: document.getElementById('doctor_email').value
    };

    fetch('http://localhost:3000/api/doctors', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify(doctorData)
    })
    .then(response => response.json())
    .then(data => {
        console.log(data);
        fetchDoctors(); // Refresh the doctor list
        clearDoctorForm(); // Clear the form after adding
    })
    .catch(error => console.error('Error adding doctor:', error));
}

function fetchDoctors() {
    fetch('http://localhost:3000/api/doctors')
    .then(response => response.json())
    .then(data => {
        const doctorList = document.getElementById('doctorList');
        doctorList.innerHTML = '';
        data.forEach(doctor => {
            const li = document.createElement('li');
            li.textContent = `${doctor.Name} - ${doctor.Specialization} - ${doctor.Phone} - ${doctor.Email}`;
            doctorList.appendChild(li);
        });
    })
    .catch(error => console.error('Error fetching doctors:', error));
}

// Function to clear the doctor form fields
function clearDoctorForm() {
    document.getElementById('doctor_id').value = '';
    document.getElementById('doctor_name').value = '';
    document.getElementById('specialization').value = '';
    document.getElementById('doctor_phone').value = '';
    document.getElementById('doctor_email').value = '';
}

function addAppointment(event) {
    event.preventDefault();
    const appointmentData = {
        AppointmentID: document.getElementById('appointment_id').value,
        DoctorID: document.getElementById('doctor_id').value,
        PatientID: document.getElementById('patient_id').value,
        TestID: document.getElementById('test_id').value,
        AppointmentDate: document.getElementById('appointment_date').value,
        Status: document.getElementById('status').value,
        AppointmentTime: document.getElementById('appointment_time').value
    };

    fetch('http://localhost:3000/api/appointments', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify(appointmentData)
    })
    .then(response => response.json())
    .then(data => {
        console.log(data);
        fetchAppointments(); // Refresh the appointment list
        clearAppointmentForm(); // Clear the form after adding
    })
    .catch(error => console.error('Error adding appointment:', error));
}

function fetchAppointments() {
    fetch('http://localhost:3000/api/appointments')
    .then(response => response.json())
    .then(data => {
        const appointmentList = document.getElementById('appointmentList');
        appointmentList.innerHTML = '';
        data.forEach(appointment => {
            const li = document.createElement('li');
            li.textContent = `Appointment ${appointment.AppointmentID} - Doctor: ${appointment.DoctorID} - Patient: ${appointment.PatientID} - Test: ${appointment.TestID} - Date: ${appointment.AppointmentDate} - Time: ${appointment.AppointmentTime} - Status: ${appointment.Status}`;
            appointmentList.appendChild(li);
        });
    })
    .catch(error => console.error('Error fetching appointments:', error));
}

// Function to clear the appointment form fields
function clearAppointmentForm() {
    document.getElementById('appointment_id').value = '';
    document.getElementById('doctor_id').value = '';
    document.getElementById('patient_id').value = '';
    document.getElementById('test_id').value = '';
    document.getElementById('appointment_date').value = '';
    document.getElementById('status').value = '';
    document.getElementById('appointment_time').value = '';
}

function addBilling(event) {
    event.preventDefault();
    const billingData = {
        BillingID: document.getElementById('billing_id').value,
        PatientID: document.getElementById('patient_id').value,
        Amount: document.getElementById('amount').value,
        BillingDate: document.getElementById('billing_date').value,
        PaymentMethod: document.getElementById('payment_method').value
    };

    fetch('http://localhost:3000/api/billing', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify(billingData)
    })
    .then(response => response.json())
    .then(data => {
        console.log(data);
        fetchBilling(); // Refresh the billing list
        clearBillingForm(); // Clear the form after adding
    })
    .catch(error => console.error('Error adding billing record:', error));
}

function fetchBilling() {
    fetch('http://localhost:3000/api/billing')
    .then(response => response.json())
    .then(data => {
        const billingList = document.getElementById('billingList');
        billingList.innerHTML = '';
        data.forEach(billing => {
            const li = document.createElement('li');
            li.textContent = `Billing ${billing.BillingID} - Patient: ${billing.PatientID} - Amount: ${billing.Amount} - Date: ${billing.BillingDate} - Payment Method: ${billing.PaymentMethod}`;
            billingList.appendChild(li);
        });
    })
    .catch(error => console.error('Error fetching billing records:', error));
}

// Function to clear the billing form fields
function clearBillingForm() {
    document.getElementById('billing_id').value = '';
    document.getElementById('patient_id').value = '';
    document.getElementById('amount').value = '';
    document.getElementById('billing_date').value = '';
    document.getElementById('payment_method').value = '';
}

function addTest(event) {
    event.preventDefault();
    const testData = {
        TestID: document.getElementById('test_id').value,
        TestName: document.getElementById('test_name').value,
        Cost: document.getElementById('test_cost').value
    };

    fetch('http://localhost:3000/api/tests', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify(testData)
    })
    .then(response => response.json())
    .then(data => {
        console.log(data);
        fetchTests(); // Refresh the test list
        clearTestForm(); // Clear the form after adding
    })
    .catch(error => console.error('Error adding test:', error));
}

function fetchTests() {
    fetch('http://localhost:3000/api/tests')
    .then(response => response.json())
    .then(data => {
        const testList = document.getElementById('testList');
        testList.innerHTML = '';
        data.forEach(test => {
            const li = document.createElement('li');
            li.textContent = `Test ${test.TestID} - Name: ${test.TestName} - Cost: ${test.Cost}`;
            testList.appendChild(li);
        });
    })
    .catch(error => console.error('Error fetching tests:', error));
}

// Function to clear the test form fields
function clearTestForm() {
    document.getElementById('test_id').value = '';
    document.getElementById('test_name').value = '';
    document.getElementById('test_cost').value = '';
}

function addInventory(event) {
    event.preventDefault();
    const inventoryData = {
        ItemID: document.getElementById('item_id').value,
        ItemName: document.getElementById('item_name').value,
        Quantity: document.getElementById('quantity').value,
        Supplier: document.getElementById('supplier').value
    };

    fetch('http://localhost:3000/api/inventory', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify(inventoryData)
    })
    .then(response => response.json())
    .then(data => {
        console.log(data);
        fetchInventory(); // Refresh the inventory list
        clearInventoryForm(); // Clear the form after adding
    })
    .catch(error => console.error('Error adding inventory item:', error));
}

function fetchInventory() {
    fetch('http://localhost:3000/api/inventory')
    .then(response => response.json())
    .then(data => {
        const inventoryList = document.getElementById('inventoryList');
        inventoryList.innerHTML = '';
        data.forEach(item => {
            const li = document.createElement('li');
            li.textContent = `Item ${item.ItemID} - Name: ${item.ItemName} - Quantity: ${item.Quantity} - Supplier: ${item.Supplier}`;
            inventoryList.appendChild(li);
        });
    })
    .catch(error => console.error('Error fetching inventory items:', error));
}

// Function to clear the inventory form fields
function clearInventoryForm() {
    document.getElementById('item_id').value = '';
    document.getElementById('item_name').value = '';
    document.getElementById('quantity').value = '';
    document.getElementById('supplier').value = '';
}

// Function to clear the form fields
function clearForm() {
    document.getElementById('patient_id').value = '';
    document.getElementById('name').value = '';
    document.getElementById('age').value = '';
    document.getElementById('gender').value = '';
    document.getElementById('phone').value = '';
    document.getElementById('address').value = '';
}