CREATE DATABASE HostelManagement;
USE HostelManagement;
CREATE TABLE Students (
    Student_ID VARCHAR(20) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15) NOT NULL,
    Address TEXT NOT NULL,
    Course VARCHAR(50) NOT NULL,
    Year_of_Study INT NOT NULL,
    Room_ID VARCHAR(10),
    Join_Date DATE NOT NULL,


   
);
drop table Students;
CREATE TABLE Rooms (
    Room_ID VARCHAR(10) PRIMARY KEY,
    Floor INT NOT NULL,
    Capacity INT NOT NULL,
    Type VARCHAR(20) NOT NULL,
    Rent_Per_Month DECIMAL(10,2) NOT NULL,
    Current_Occupancy INT DEFAULT 0,
    Status VARCHAR(20) DEFAULT 'Available' CHECK (Status IN ('Available', 'Occupied', 'Under Maintenance'))
);
CREATE TABLE Payments (
    Payment_ID INT,AUTO_INCREMENT  varchar(10) primary key,
    Student_ID VARCHAR(20) NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Payment_Date DATE NOT NULL,
    Due_Date DATE NOT NULL,
    Payment_Type VARCHAR(30) NOT NULL,
    Status VARCHAR(15) NOT NULL CHECK (Status IN ('Paid', 'Pending', 'Late')),
    Transaction_ID VARCHAR(50),
    CONSTRAINT fk_student_payment FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID)
);

CREATE TABLE Complaints (
    Complaint_ID INT PRIMARY KEY,
    Student_ID VARCHAR(20) NOT NULL,
    Room_ID VARCHAR(10) NOT NULL,
    Description TEXT NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Status VARCHAR(20) DEFAULT 'Pending' CHECK (Status IN ('Pending', 'In Progress', 'Resolved')),
    Reported_Date DATETIME DEFAULT CURRENT_TIMESTAMP,
    Resolved_Date DATETIME,
    Staff_Assigned VARCHAR(20),
    CONSTRAINT fk_student_complaint FOREIGN KEY (Student_ID) REFERENCES Students(Student_ID),
    CONSTRAINT fk_room_complaint FOREIGN KEY (Room_ID) REFERENCES Rooms(Room_ID)
);
CREATE TABLE Staff (
    Staff_ID VARCHAR(20) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Role VARCHAR(50) NOT NULL,
    Shift VARCHAR(20) NOT NULL,
    Contact_Number VARCHAR(15) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL,
    Join_Date DATE NOT NULL
);
INSERT INTO Students (Student_ID, Name, Email, Phone, Address, Course, Year_of_Study, Room_ID, Join_Date)
VALUES 
('S2023001', 'Rahul Sharma', 'rahul.sharma@college.edu', '9876543210', '123 Main St, Delhi', 'Computer Science', 3, 'R101', '2023-08-01'),
('S2023002', 'Priya Patel', 'priya.patel@college.edu', '8765432109', '456 Elm St, Mumbai', 'Electrical Engineering', 2, 'R102', '2023-08-01');

INSERT INTO Rooms (Room_ID, Floor, Capacity, Type, Rent_Per_Month, Current_Occupancy, Status)
VALUES 
('R101', 1, 2, 'Non-AC', 5000.00, 1, 'Occupied'),
('R102', 1, 3, 'AC', 7500.00, 1, 'Occupied'),
('R201', 2, 2, 'Non-AC', 5000.00, 0, 'Available');

INSERT INTO Payments (Payment_ID, Student_ID, Amount, Payment_Date, Due_Date, Payment_Type, Status, Transaction_ID)
VALUES 
(1002, 'S2023002', 7500.00, '2023-09-12', '2023-09-10', 'Monthly Rent', 'Late', 'TXN123457'),
(1003, 'S2023001', 1000.00, '2023-09-15', '2023-09-20', 'Security Deposit', 'Paid', 'TXN123458');

INSERT INTO Complaints (Student_ID, Room_ID, Description, Category, Status, Staff_Assigned)
VALUES 
('S2023001', 'R101', 'AC not cooling properly', 'AC Issue', 'In Progress', 'STF1001'),
('S2023002', 'R102', 'Leaking pipe in bathroom', 'Plumbing', 'Pending', NULL);

INSERT INTO Staff (Staff_ID, Name, Role, Shift, Contact_Number, Salary, Join_Date)
VALUES 
('STF1001', 'Ramesh Kumar', 'Electrician', 'Morning', '7654321098', 25000.00, '2022-01-15'),
('STF1002', 'Sunita Devi', 'Cleaner', 'Morning', '6543210987', 18000.00, '2022-03-10');

SELECT s.Student_ID, s.Name, s.Course ,r.Room_ID, r.Type, r.Rent_Per_Month
FROM Students s
JOIN Rooms r ON s.Room_ID = r.Room_ID;

SELECT p.Payment_ID, s.Name, s.Student_ID, p.Amount, p.Due_Date
FROM Payments p
JOIN Students s ON p.Student_ID = s.Student_ID
WHERE p.Status = 'Pending';

SELECT p.Payment_ID, s.Name, s.Student_ID, p.Amount, p.Due_Date
FROM Payments p
JOIN Students s ON p.Student_ID = s.Student_ID
WHERE p.Status = 'Pending';
SELECT c.Complaint_ID, s.Name AS Student_Name, r.Room_ID, c.Description, c.Status, c.Reported_Date
FROM Complaints c
JOIN Students s ON c.Student_ID = s.Student_ID
JOIN Rooms r ON c.Room_ID = r.Room_ID;

SELECT Staff_ID, Name, Role, Contact_Number
FROM Staff
WHERE Shift = 'Morning';

UPDATE Students
SET Room_ID = 'R201'
WHERE Student_ID = 'S2023001';

UPDATE Rooms
SET Current_Occupancy = Current_Occupancy + 1,
    Status = CASE WHEN Current_Occupancy + 1 = Capacity THEN 'Occupied' ELSE Status END
WHERE Room_ID = 'R201';
UPDATE Payments
SET Status = 'Paid',
    Payment_Date = CURRENT_DATE,
    Transaction_ID = 'TXN789012'
WHERE Payment_ID = 3;

UPDATE Rooms
SET Status = 'Under Maintenance'
WHERE Room_ID = 'R101';

UPDATE Complaints
SET Status = 'Resolved',
    Resolved_Date = CURRENT_TIMESTAMP,
    Staff_Assigned = 'STF1001'
WHERE Complaint_ID = 1;


SELECT s.Student_ID, s.Name, s.Email, s.Phone, 
       r.Room_ID, r.Floor, r.Type, r.Rent_Per_Month
FROM Students s
JOIN Rooms r ON s.Room_ID = r.Room_ID;
SELECT p.Payment_ID, s.Student_ID, s.Name, 
       p.Amount, p.Payment_Date, p.Due_Date, p.Status
FROM Payments p
JOIN Students s ON p.Student_ID = s.Student_ID;


SELECT c.Complaint_ID, s.Name AS Student_Name, 
       r.Room_ID, r.Floor, c.Description, 
       c.Status, c.Reported_Date, st.Name AS Staff_Assigned
FROM Complaints c
JOIN Students s ON c.Student_ID = s.Student_ID
JOIN Rooms r ON c.Room_ID = r.Room_ID
LEFT JOIN Staff st ON c.Staff_Assigned = st.Staff_ID;





		
