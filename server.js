-- Sample Data for Laboratory Management System

-- Insert 10 sample patients
INSERT INTO patient (PatientID, Name, DateOfBirth, Gender, ContactNumber, Address) VALUES
('P0001', 'John Doe', '1994-01-01', 'Male', '1234567890', '123 Main St'),
('P0002', 'Jane Smith', '1999-01-01', 'Female', '2345678901', '456 Oak Ave'),
('P0003', 'Alice Johnson', '1983-01-01', 'Female', '3456789012', '789 Pine Rd'),
('P0004', 'Bob Brown', '1988-01-01', 'Male', '4567890123', '321 Maple St'),
('P0005', 'Carol White', '1995-01-01', 'Female', '5678901234', '654 Elm St'),
('P0006', 'David Green', '1973-01-01', 'Male', '6789012345', '987 Cedar Ave'),
('P0007', 'Eva Black', '1978-01-01', 'Female', '7890123456', '159 Spruce Rd'),
('P0008', 'Frank Blue', '1963-01-01', 'Male', '8901234567', '753 Birch St'),
('P0009', 'Grace Yellow', '1968-01-01', 'Female', '9012345678', '852 Walnut Ave'),
('P0010', 'Henry Orange', '1958-01-01', 'Male', '0123456789', '951 Chestnut Rd');

-- Insert 10 sample doctors
INSERT INTO doctor (DoctorID, Name, Specialty, ContactNumber) VALUES
('D0001', 'Dr. House', 'Diagnostics', '1111111111'),
('D0002', 'Dr. Wilson', 'Oncology', '2222222222'),
('D0003', 'Dr. Cameron', 'Immunology', '3333333333'),
('D0004', 'Dr. Foreman', 'Neurology', '4444444444'),
('D0005', 'Dr. Chase', 'Surgery', '5555555555'),
('D0006', 'Dr. Taub', 'Plastic Surgery', '6666666666'),
('D0007', 'Dr. Adams', 'Pediatrics', '7777777777'),
('D0008', 'Dr. Baker', 'Cardiology', '8888888888'),
('D0009', 'Dr. Clark', 'Dermatology', '9999999999'),
('D0010', 'Dr. Davis', 'Psychiatry', '0000000000');

-- Insert 10 sample appointments
INSERT INTO appointment (AppointmentID, PatientID, DoctorID, AppointmentDate, Status) VALUES
('A0001', 'P0001', 'D0001', '2024-07-01 09:00:00', 'Scheduled'),
('A0002', 'P0002', 'D0002', '2024-07-02 10:00:00', 'Completed'),
('A0003', 'P0003', 'D0003', '2024-07-03 11:00:00', 'Cancelled'),
('A0004', 'P0004', 'D0004', '2024-07-04 12:00:00', 'Scheduled'),
('A0005', 'P0005', 'D0005', '2024-07-05 13:00:00', 'Completed'),
('A0006', 'P0006', 'D0006', '2024-07-06 14:00:00', 'Scheduled'),
('A0007', 'P0007', 'D0007', '2024-07-07 15:00:00', 'Completed'),
('A0008', 'P0008', 'D0008', '2024-07-08 16:00:00', 'Cancelled'),
('A0009', 'P0009', 'D0009', '2024-07-09 17:00:00', 'Scheduled'),
('A0010', 'P0010', 'D0010', '2024-07-10 18:00:00', 'Completed');

-- Insert 10 sample tests
INSERT INTO test (TestID, TestName, Description, Cost) VALUES
('T0001', 'Blood Test', 'Basic blood test', 50.00),
('T0002', 'Urine Test', 'Urinalysis', 30.00),
('T0003', 'X-Ray', 'Chest X-Ray', 100.00),
('T0004', 'MRI', 'Magnetic Resonance Imaging', 500.00),
('T0005', 'CT Scan', 'Computed Tomography Scan', 400.00),
('T0006', 'ECG', 'Electrocardiogram', 150.00),
('T0007', 'Ultrasound', 'Ultrasound imaging', 200.00),
('T0008', 'Allergy Test', 'Allergy screening', 75.00),
('T0009', 'Biopsy', 'Tissue biopsy', 600.00),
('T0010', 'Endoscopy', 'Endoscopic examination', 350.00);

-- Insert 10 sample billing records
INSERT INTO billing_new (BillID, PatientID, TotalAmount, PaymentStatus) VALUES
('B0001', 'P0001', 100.00, 'Paid'),
('B0002', 'P0002', 200.00, 'Pending'),
('B0003', 'P0003', 150.00, 'Paid'),
('B0004', 'P0004', 300.00, 'Pending'),
('B0005', 'P0005', 250.00, 'Paid'),
('B0006', 'P0006', 400.00, 'Pending'),
('B0007', 'P0007', 350.00, 'Paid'),
('B0008', 'P0008', 450.00, 'Pending'),
('B0009', 'P0009', 500.00, 'Paid'),
('B0010', 'P0010', 550.00, 'Pending');

-- Insert 10 sample inventory items
INSERT INTO inventory (ItemID, ItemName, Quantity, Unit) VALUES
('I0001', 'Syringe', 100, 'pcs'),
('I0002', 'Gloves', 200, 'boxes'),
('I0003', 'Bandages', 150, 'rolls'),
('I0004', 'Stethoscope', 50, 'pcs'),
('I0005', 'Thermometer', 75, 'pcs'),
('I0006', 'Scalpel', 30, 'pcs'),
('I0007', 'IV Drip', 60, 'pcs'),
('I0008', 'Wheelchair', 10, 'pcs'),
('I0009', 'Oxygen Tank', 20, 'pcs'),
('I0010', 'Defibrillator', 5, 'pcs');

-- Insert 10 sample pitfalls
INSERT INTO pitfalls (PitfallID, PatientID, TestID, Description, DateIdentified, Severity, Status) VALUES
('PF001', 'P0001', 'T0001', 'Missed follow-up', '2024-06-01', 'High', 'Open'),
('PF002', 'P0002', 'T0002', 'Incorrect dosage', '2024-06-02', 'Medium', 'Resolved'),
('PF003', 'P0003', 'T0003', 'Delayed test result', '2024-06-03', 'Low', 'Open'),
('PF004', 'P0004', 'T0004', 'Miscommunication', '2024-06-04', 'High', 'Resolved'),
('PF005', 'P0005', 'T0005', 'Equipment failure', '2024-06-05', 'Medium', 'Open'),
('PF006', 'P0006', 'T0006', 'Data entry error', '2024-06-06', 'Low', 'Resolved'),
('PF007', 'P0007', 'T0007', 'Missed appointment', '2024-06-07', 'High', 'Open'),
('PF008', 'P0008', 'T0008', 'Incorrect test', '2024-06-08', 'Medium', 'Resolved'),
('PF009', 'P0009', 'T0009', 'Late billing', '2024-06-09', 'Low', 'Open'),
('PF010', 'P0010', 'T0010', 'Lost sample', '2024-06-10', 'High', 'Resolved');
