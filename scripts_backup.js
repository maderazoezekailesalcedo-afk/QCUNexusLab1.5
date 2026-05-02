<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Manage Inventory</title>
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
        <h1>Manage Inventory</h1>
        <nav>
            <div><a href="index.html"><i class="fas fa-home"></i> Home</a></div>
            <div><a href="patients.html"><i class="fas fa-user-injured"></i> Patients</a></div>
            <div><a href="doctors.html"><i class="fas fa-user-md"></i> Doctors</a></div>
            <div><a href="appointments.html"><i class="fas fa-calendar-check"></i> Appointments</a></div>
            <div><a href="billing.html"><i class="fas fa-file-invoice-dollar"></i> Billing</a></div>
            <div><a href="tests.html"><i class="fas fa-vials"></i> Tests</a></div>
            <div><a href="inventory.html"><i class="fas fa-boxes"></i> Inventory</a></div>
        </nav>
    </header>
    <main>
        <h2>Add Inventory Item</h2>
        <form id="inventoryForm">
            <input type="text" id="item_name" placeholder="Item Name" required />
            <input type="number" id="quantity" placeholder="Quantity" required />
            <button type="submit">Add Item</button>
        </form>
        <div id="inventoryResultMessage"></div>
        <h2>Inventory List</h2>
        <ul id="inventoryList"></ul>
    </main>
    <script>
        // Fetch inventory list from backend API and display
        function fetchInventory() {
            fetch('/api/inventory')
            .then(response => {
                if (!response.ok) {
                    throw new Error('Network response was not ok: ' + response.statusText);
                }
                return response.json();
            })
            .then(data => {
                const inventoryList = document.getElementById('inventoryList');
                if (!inventoryList) {
                    console.error('Inventory list element not found');
                    return;
                }
                inventoryList.innerHTML = '';
                data.forEach(item => {
                    const li = document.createElement('li');
                    li.textContent = `${item.ItemName} - Quantity: ${item.Quantity}`;
                    // Add delete button
                    const deleteButton = document.createElement('button');
                    deleteButton.textContent = 'Delete';
                    deleteButton.style.marginLeft = '10px';
                    deleteButton.addEventListener('click', () => {
                        deleteInventory(item.ItemID);
                    });
                    li.appendChild(deleteButton);
                    inventoryList.appendChild(li);
                });
            })
            .catch(error => {
                console.error('Error fetching inventory:', error);
                const inventoryList = document.getElementById('inventoryList');
                inventoryList.innerHTML = '<li>Error loading inventory list.</li>';
            });
        }

        // Delete inventory item by InventoryID
        function deleteInventory(inventoryId) {
            if (!confirm('Are you sure you want to delete this inventory item?')) {
                return;
            }
            fetch(`/api/inventory/${inventoryId}`, {
                method: 'DELETE'
            })
            .then(response => {
                if (!response.ok) {
                    throw new Error('Failed to delete inventory item');
                }
                return response.json();
            })
            .then(data => {
                alert(data.message);
                fetchInventory(); // Refresh list
            })
            .catch(error => {
                alert('Error deleting inventory item: ' + error);
            });
        }

        // Call fetchInventory on page load
        document.addEventListener('DOMContentLoaded', fetchInventory);

        // Handle form submission to add inventory item
        document.getElementById('inventoryForm').addEventListener('submit', function(event) {
            event.preventDefault();

            const inventoryData = {
                ItemName: document.getElementById('item_name').value,
                Quantity: document.getElementById('quantity').value
            };

            fetch('/api/inventory', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(inventoryData)
            })
            .then(response => response.json())
            .then(data => {
                const resultDiv = document.getElementById('inventoryResultMessage');
                if (data.error) {
                    resultDiv.textContent = 'Error: ' + data.error;
                    resultDiv.style.color = 'red';
                } else {
                    resultDiv.textContent = 'Inventory item added successfully';
                    resultDiv.style.color = 'green';
                    fetchInventory(); // Refresh list
                    this.reset();
                }
            })
            .catch(error => {
                const resultDiv = document.getElementById('inventoryResultMessage');
                resultDiv.textContent = 'Error adding inventory item: ' + error;
                resultDiv.style.color = 'red';
            });
        });
    </script>
</body>
</html>
