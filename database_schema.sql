# Laboratory Management System

## Project Overview
The Laboratory Management System is a web-based application designed to manage various aspects of a medical laboratory including patient records, doctor information, appointments, tests, lab results, billing, inventory, and pitfalls tracking. The system provides a RESTful API backend with authentication and a static frontend interface.

## Features
- Patient management (CRUD operations)
- Doctor management
- Appointment scheduling and tracking
- Test catalog and lab results management
- Billing and payment status tracking
- Inventory management for lab supplies
- Pitfalls tracking for quality control
- User authentication with JWT
- Secure password storage with bcrypt

## Technology Stack
- Backend: Node.js, Express.js
- Database: MySQL
- Authentication: JSON Web Tokens (JWT), bcrypt
- Frontend: Static HTML, CSS, JavaScript
- Other: CORS, body-parser

## Database Schema Summary
The database consists of the following main tables:
- `patient`: Stores patient details
- `doctor`: Stores doctor details
- `appointment`: Manages appointments between patients and doctors
- `test`: Catalog of lab tests
- `labresult`: Records of lab test results
- `billing_new`: Billing records for patients
- `labtechnician`: Lab technician details
- `inventory`: Lab inventory items
- `pitfalls`: Tracks issues or pitfalls related to tests and patients
- `users`: User accounts for authentication

Triggers are implemented to automate ID generation, logging, billing updates, and data integrity.

## Installation and Setup

### Prerequisites
- Node.js (v14 or higher recommended)
- MySQL Server
- npm (Node package manager)

### Clone the Repository
```bash
git clone <repository-url>
cd lab_management_system
```

### Install Dependencies
```bash
npm install
```

## Database Setup

1. Create the database and tables:

- Use the SQL scripts provided in the project to create the database schema and tables. Run the following script:

```sql
source database_schema.sql;
```

2. Apply triggers:

```sql
source triggers.sql;
```

3. Load sample data:

```sql
source sample_data_full.sql;
```
source sample_data_full.sql;
source triggers.sql;

### Configure Database Connection

Create a `.env` file in the root directory (you can copy from `.env.example`) and set your MySQL credentials:

```
DB_HOST=localhost
DB_USER=your_mysql_username
DB_PASSWORD=your_mysql_password
DB_NAME=laboratory_management
JWT_SECRET=your_jwt_secret_key
PORT=3000
```

Update `server.js` to use these environment variables for database connection and JWT secret.

### Running the Application

Start the server:

```bash
npm start
```

The server will run on `http://localhost:3000`. Access the frontend via this URL.

## API Endpoints Overview

- `POST /api/register` - Register a new user
- `POST /api/login` - User login, returns JWT token
- Protected routes (require JWT token):
  - `GET /api/patients` - List patients
  - `POST /api/patients` - Add patient
  - `DELETE /api/patients/:PatientID` - Delete patient
  - Similar CRUD endpoints for doctors, appointments, billing, tests, inventory, pitfalls

Refer to `server.js` for full API details.

## Authentication

The system uses JWT for authentication. After login, include the token in the `Authorization` header as `Bearer <token>` for protected API requests.

## Folder Structure

```
lab_management_system/
│
├── static/                 # Frontend static files (HTML, CSS, JS)
│   ├── css/
│   ├── js/
│   ├── sql/
│   └── *.html
│
├── triggers_update.sql     # SQL triggers for database automation
├── sample_data.sql         # Sample data for database
├── sample_data_inventory.sql # Sample inventory data
├── server.js               # Node.js Express server
├── package.json            # Node.js dependencies and scripts
├── LABORATORY_MANAGEMENT_SYSTEM_PROJECT_REPORT.txt # Database schema report
└── README.md               # This file
```

## Contributing

Contributions are welcome. Please fork the repository and create a pull request.

## License

This project is licensed under the ISC License.
