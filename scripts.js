<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Home</title>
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
        <h1>Home</h1>
        <nav>
            <div><a href="index.html"><i class="fas fa-home"></i> Home</a></div>
            <div><a href="patients.html"><i class="fas fa-user-injured"></i> Patients</a></div>
            <div><a href="doctors.html"><i class="fas fa-user-md"></i> Doctors</a></div>
            <div><a href="appointments.html"><i class="fas fa-calendar-check"></i> Appointments</a></div>
            <div><a href="billing.html"><i class="fas fa-file-invoice-dollar"></i> Billing</a></div>
            <div><a href="tests.html"><i class="fas fa-vials"></i> Tests</a></div>
            <!-- Inventory link removed as inventory page is removed -->
            <div><a href="#" class="logout-button" id="logoutBtn">Logout</a></div>
        </nav>
    </header>
    <main>
        <h2>Welcome to the Laboratory Management System</h2>
        <p>Select an option from the navigation bar to get started.</p>
    </main>
    <script>
        // Logout button handler
        document.getElementById('logoutBtn').addEventListener('click', function(event) {
            event.preventDefault();
            localStorage.removeItem('token');
            window.location.href = 'login.html';
        });

        // Redirect to index if not authenticated
        if (!localStorage.getItem('token')) {
            window.location.href = 'login.html';
        }
    </script>
</body>
</html>
