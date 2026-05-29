create database hms;

use hms;

select * from Doctors;


# To create Patients table
create table Patients(
   patient_id int primary key auto_increment,
   name varchar(20) not null,
   gender varchar(10) check(gender in ("Male","Female","Other")),
   phone_number varchar(20),
   address varchar(100),
   blood_group varchar(5),
   created_at timestamp default current_timestamp,
   email varchar(25),
   date_of_birth date,
   marital_status varchar(20) check(marital_status in("Single","Married")),
   occupation varchar(50),
   height decimal(5,2),
   weight decimal(5,2),
   nationality varchar(25),
   preferred_language varchar(25)
);

# Display Patients table
desc Patients;   

# To create Patient_History
create table Patient_History(
   history_id int primary key auto_increment,
   patient_id int,
   disease varchar(100),
   surgery_details varchar(150),
   allergies varchar(100),
   notes text,
   chronic_diseases varchar(100),
   smoking_status varchar(20),
   alcohol_usage varchar(20),
   previous_medications varchar(100),
   vaccination_details varchar(100),
   Foreign key (Patient_id) References Patients(patient_id)
);  

desc Patient_History;

-- To creaate patient_insurance table
CREATE TABLE Patient_Insurance (
    insurance_id INT PRIMARY KEY,
    patient_id INT,
    provider_name VARCHAR(50),
    policy_number VARCHAR(50) UNIQUE,
    coverage_amount DECIMAL(10,2),
    expiry_date DATE,
    insurance_type VARCHAR(30),
    issue_date DATE,
    agent_name VARCHAR(50),
    contact_number VARCHAR(15),
    claim_limit DECIMAL(10,2),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

desc patient_insurance;



-- To create Patient_admissions table
CREATE TABLE Patient_Admissions (
    admission_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    room_id INT,
    admit_date DATE,
    discharge_date DATE,
    reason VARCHAR(100),
    admission_type VARCHAR(30),
    ward_type VARCHAR(30),
    initial_condition VARCHAR(100),
    discharge_summary VARCHAR(150),
    admitted_by VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

desc Patient_Admissions;



-- To create Emergency_Contacts
CREATE TABLE Emergency_Contacts (
    contact_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    name VARCHAR(50),
    relation VARCHAR(30),
    phone VARCHAR(15),
    alternate_phone VARCHAR(15),
    address VARCHAR(150),
    email VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

desc Emergency_Contacts;



-- To create Doctors table
create table Doctors(
   doctor_id int auto_increment primary key ,
   name varchar(50),
   specialization varchar(50),
   phone varchar(20),
   experience int,
   department_id int,
   email varchar(30) unique,
   qualification varchar(20),
   joining_data Date,
   consultation_fee decimal(10,2),
   status varchar(20),
   profile_photo varchar(255)
  -- foreign key(department_id) References Department(department_id)
);   

desc Doctors;


   
-- To create Doctor_Schedule table
create table Doctor_Schedule(
   schedule_id int auto_increment primary key,
   doctor_id int,
   available_day varchar(10),
   start_time time,
   end_time time,
   shift_type varchar(20),
   max_patients_per_day int,
   break_time time,
   foreign key(doctor_id) references Doctors(doctor_id),
   check (max_patients_per_day>=0),  -- avoids negative values
   check (end_time > start_time) -- avoids wrong timing
);   

desc Doctor_Schedule;



-- To create Department table
create table Departments(
   department_id int auto_increment primary key,
   department_name varchar(20),
   description varchar(100),
   head_of_department int,
   contact_number varchar(20),
   location varchar(20),
   foreign key(head_of_department) references Doctors(doctor_id)
);   

desc Departments;





-- To create Staff Table
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    role VARCHAR(30),
    phone VARCHAR(15),
    salary DECIMAL(10,2),
    department_id INT,
    email VARCHAR(50) UNIQUE,
    joining_date DATE,
    shift VARCHAR(20),
    address VARCHAR(150),
    status VARCHAR(20),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),

    CHECK (salary >= 0)
);

desc Staff;



-- To create Staff_Attendance table
CREATE TABLE Staff_Attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    staff_id INT,
    date DATE,
    status VARCHAR(20),
    check_in_time TIME,
    check_out_time TIME,
    working_hours DECIMAL(5,2),
    FOREIGN KEY (staff_id) REFERENCES Staff(staff_id),
    CHECK (working_hours >= 0),
    CHECK (check_out_time > check_in_time)
);

desc Staff_Attendance;


-- To create Appointments table
create table Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    date DATE,
    time TIME,
    status_id INT,
    reason_for_visit VARCHAR(150),
    token_number INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
    -- FOREIGN KEY (status_id) REFERENCES Appointment_Status(status_id)
);

desc Appointments;



-- To create Appointmant_Status
create table Appointment_Status (
    status_id INT AUTO_INCREMENT PRIMARY KEY,
    status_name VARCHAR(30),
    description VARCHAR(100)
);

desc Appointment_Status;



-- Create Doctor_Reviews table
CREATE TABLE Doctor_Reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_id INT,
    patient_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comments VARCHAR(200),
    review_date DATE,
    review_title VARCHAR(100),
    response_from_doctor VARCHAR(200),

    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);
desc Doctor_Reviews;


-- Create Treatment table
CREATE TABLE Treatments (
    treatment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    diagnosis VARCHAR(150),
    treatment_details VARCHAR(200),
    date DATE,
    severity_level VARCHAR(20),
    follow_up_date DATE,
    notes VARCHAR(200),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

desc Treatments;


-- To create Prescriptions table
CREATE TABLE Prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    treatment_id INT,
    medicine_name VARCHAR(100),
    dosage VARCHAR(50),
    duration VARCHAR(50),
    frequency VARCHAR(50),
    instructions VARCHAR(200),
    FOREIGN KEY (treatment_id) REFERENCES Treatments(treatment_id)
);

desc Prescriptions;




-- To create Lab_Tests table
CREATE TABLE Lab_Tests (
    test_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    test_name VARCHAR(100),
    test_date DATE,
    test_status VARCHAR(30),
    lab_technician VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

desc Lab_Tests;


-- To create Lab_Reports table
CREATE TABLE Lab_Reports (
    report_id INT AUTO_INCREMENT PRIMARY KEY,
    test_id INT,
    result VARCHAR(200),
    remarks VARCHAR(150),
    report_date DATE,
    file_path VARCHAR(255),
    approved_by INT,
    FOREIGN KEY (test_id) REFERENCES Lab_Tests(test_id),
    FOREIGN KEY (approved_by) REFERENCES Doctors(doctor_id)
);

desc Lab_Reports;

select * from Lab_Reports;

-- To create Medical_Records table
CREATE TABLE Medical_Records (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    description VARCHAR(200),
    file_path VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    record_type VARCHAR(50),
    uploaded_by INT,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (uploaded_by) REFERENCES Staff(staff_id)
);

desc Medical_Records;

select * from Medical_Records;

-- To create Billing table
CREATE TABLE Billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    total_amount DECIMAL(10,2),
    bill_date DATE,
    tax_amount DECIMAL(10,2),
    discount DECIMAL(10,2),
    final_amount DECIMAL(10,2),
    payment_status VARCHAR(30),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

desc Billing;


-- To create Payments Table
CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    bill_id INT,
    amount_paid DECIMAL(10,2),
    payment_mode VARCHAR(30),
    payment_date DATE,
    transaction_id VARCHAR(100),
    payment_gateway VARCHAR(50),
    status VARCHAR(30),
    FOREIGN KEY (bill_id) REFERENCES Billing(bill_id)
);

desc Payments;



-- To create Insurance_claims table
CREATE TABLE Insurance_Claims (
    claim_id INT AUTO_INCREMENT PRIMARY KEY,
    insurance_id INT,
    bill_id INT,
    claim_amount DECIMAL(10,2),
    status VARCHAR(30),
    approval_date DATE,
    rejection_reason VARCHAR(150),
    FOREIGN KEY (insurance_id) REFERENCES Patient_Insurance(insurance_id),
    FOREIGN KEY (bill_id) REFERENCES Billing(bill_id)
);

desc Insurance_Claims;



-- To create Rooms table
CREATE TABLE Rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_type VARCHAR(30),
    charge_per_day DECIMAL(10,2),
    status VARCHAR(20),
    floor_number INT,
    capacity INT
);

desc Rooms;



-- To create Beds table
CREATE TABLE Beds (
    bed_id INT AUTO_INCREMENT PRIMARY KEY,
    room_id INT,
    bed_number INT,
    status VARCHAR(20),
    bed_type VARCHAR(30),
    last_cleaned_date DATE,
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

desc Beds;


-- To create Medicines Tables
CREATE TABLE Medicines (
    medicine_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2),
    quantity INT,
    expiry_date DATE,
    manufacturer VARCHAR(100),
    batch_number VARCHAR(50),
    supplier_name VARCHAR(100)
);

desc Medicines;



-- To create Pharmacy_sales table
CREATE TABLE Pharmacy_Sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    medicine_id INT,
    quantity INT,
    total_price DECIMAL(10,2),
    sale_date DATE,
    discount DECIMAL(10,2),
    payment_mode VARCHAR(30),
    billed_by INT,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (medicine_id) REFERENCES Medicines(medicine_id),
    FOREIGN KEY (billed_by) REFERENCES Staff(staff_id)
);

desc Pharmacy_Sales;


-- To create Appointment_Log table
CREATE TABLE Appointment_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT,
    status_id INT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id),
    FOREIGN KEY (status_id) REFERENCES Appointment_Status(status_id)
);

desc Appointment_Log;


-- To create Department_Doctors table
CREATE TABLE Department_Doctors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_id INT,
    department_id INT,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

desc Department_Doctors;


-- To create Prescription_Items table
CREATE TABLE Prescription_Items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    prescription_id INT,
    medicine_id INT,
    dosage VARCHAR(50),
    duration VARCHAR(50),
    FOREIGN KEY (prescription_id) REFERENCES Prescriptions(prescription_id),
    FOREIGN KEY (medicine_id) REFERENCES Medicines(medicine_id)
);

desc Prescription_Items;



-- To create Users table
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50),
    password VARCHAR(100),
    role VARCHAR(20), -- admin, doctor, staff
    linked_id INT
);

desc Users;


-- Alter
-- Add Column
-- 1) Hospital wants to store whether a patient is in critical condition.
Alter table Patients add column is_critical_condition boolean; 

desc Patients;

-- 2) Management needs to track doctor’s availability (Available/Not Available)
Alter table Doctors add column Availabilty_status varchar(20);

desc Doctors;

-- Delete
-- 3) Write an SQL query to remove (delete) the created_at column from the Patients table.
Alter table Patients drop column created_at;

desc Patients;

-- Modify column
-- 4) Write an SQL query to change the datatype of the email column in the Patients table from VARCHAR(25) to VARCHAR(50).
Alter table Patients modify email varchar(50);

desc Patients;

-- Rename Column name
-- 5) Write an SQL query to rename the column joining_data to joining_date in the Doctors table.
Alter table Doctors rename column joining_data to joining_date;

desc Doctors;

-- 6)Write an SQL query to add a foreign key constraint on department_id in the Doctors table referencing the Departments table.
Alter table Doctors add constraint doctor_department
foreign key(department_id) References Departments(department_id);

desc Doctors;

-- 7)Write an SQL query to add a foreign key constraint on room_id in the Patient_Admissions table referencing the Rooms table
Alter table Patient_Admissions 
add constraint admission_room
foreign key(room_id) references Rooms(room_id);

desc Patient_Admissions;

-- ALTER TABLE Patient_Admissions 
-- DROP FOREIGN KEY admission_room;

-- ALTER TABLE Patient_Admissions 
-- ADD CONSTRAINT admission_room
-- FOREIGN KEY (room_id) REFERENCES Rooms(room_id);

-- desc Patient_Admissions;

-- desc Doctors;

Alter table Doctors rename column Availabilty_status to Availability_status;

desc Doctors;

-- Insert data Patient table
INSERT INTO Patients
(name,gender,phone_number,address,blood_group,email,date_of_birth,marital_status,occupation,height,weight,nationality,preferred_language,is_critical_condition)
VALUES

('Arun Kumar','Male','9876500001','Chennai','A+','arun@gmail.com','1990-01-01','Single','Engineer',170,65,'Indian','Tamil',0),
('Priya Sharma','Female','9876500002','Coimbatore','B+',NULL,'1991-02-02','Married','Teacher',160,55,'Indian','Tamil',0),
('Rahul Verma','Male',NULL,'Madurai','O+','rahul@gmail.com','1992-03-03','Single','Doctor',172,70,'Indian','Hindi',0),
('Sneha Reddy','Female','9876500004',NULL,'AB+','sneha@gmail.com','1993-04-04','Married','Nurse',158,52,'Indian','Telugu',0),
('Karthik Raj','Male','9876500005','Trichy',NULL,'karthik@gmail.com','1994-05-05','Single','Driver',175,75,'Indian','Tamil',1),
('Divya Nair','Female','9876500006','Erode','B-','divya@gmail.com',NULL,'Married','Designer',162,58,'Indian','Malayalam',0),
('Vijay Kumar','Male','9876500007','Vellore','O-','vijay@gmail.com','1996-07-07',NULL,'Developer',171,68,'Indian','Tamil',0),
('Anjali Mehta','Female','9876500008','Tirunelveli','AB-',NULL,'1997-08-08','Married',NULL,159,54,'Indian','Hindi',0),
('Suresh Babu','Male','9876500009','Karur','A+','suresh@gmail.com','1998-09-09','Single','Mechanic',NULL,78,'Indian','Tamil',0),
('Pooja Singh','Female','9876500010','Thoothukudi','B+','pooja@gmail.com','1999-10-10','Married','Lawyer',163,NULL,'Indian','Hindi',1),
('Ajith Kumar','Male',NULL,'Chennai','O+','ajith@gmail.com','1990-11-11','Single','Engineer',170,66,NULL,'Tamil',0),
('Meera Iyer','Female','9876500012','Coimbatore','AB+','meera@gmail.com','1991-12-12','Married','Teacher',161,56,'Indian',NULL,0),
('Ramesh Patel','Male','9876500013','Madurai','A-',NULL,'1992-01-13','Single','Doctor',173,71,'Indian','Gujarati',0),
('Lakshmi Devi','Female','9876500014',NULL,'B-','lakshmi@gmail.com','1993-02-14','Married','Nurse',157,53,'Indian','Tamil',0),
('Manoj Kumar','Male','9876500015','Trichy','O-','manoj@gmail.com',NULL,'Single','Driver',177,79,'Indian','Hindi',1),
('Keerthana','Female','9876500016','Erode','AB-','keerthana@gmail.com','1995-04-16',NULL,'Designer',164,59,'Indian','Tamil',0),
('Harish Kumar','Male','9876500017','Vellore','A+','harish@gmail.com','1996-05-17','Single',NULL,172,69,'Indian','Tamil',0),
('Nivetha Raj','Female',NULL,'Tirunelveli','B+','nivetha@gmail.com','1997-06-18','Married','Professor',160,55,'Indian','Tamil',0),
('Gokul Krishna','Male','9876500019','Karur',NULL,'gokul@gmail.com','1998-07-19','Single','Mechanic',175,76,'Indian','Malayalam',0),
('Shalini Rao','Female','9876500020','Thoothukudi','AB+','shalini@gmail.com','1999-08-20','Married','Lawyer',162,58,NULL,'English',1),
('Rohit Sharma','Male','9876500021','Chennai','A+','rohit@gmail.com','1990-09-21','Single','Engineer',171,67,'Indian','Hindi',0),
('Aishwarya Rai','Female',NULL,'Coimbatore','B+','aishwarya@gmail.com','1991-10-22','Married','Teacher',160,55,'Indian','Tamil',0),
('Praveen Kumar','Male','9876500023',NULL,'O+','praveen@gmail.com','1992-11-23','Single','Doctor',173,72,'Indian','Tamil',0),
('Deepika Nair','Female','9876500024','Madurai',NULL,NULL,'1993-12-24','Married','Nurse',158,53,'Indian','Malayalam',0),
('Saravanan','Male','9876500025','Trichy','A-','saravanan@gmail.com',NULL,'Single','Driver',176,77,'Indian','Tamil',1),
('Nandhini','Female','9876500026','Erode','B-','nandhini@gmail.com','1995-02-26',NULL,'Designer',163,58,NULL,'Tamil',0),
('Kishore Kumar','Male',NULL,'Vellore','O-','kishore@gmail.com','1996-03-27','Single','Developer',172,NULL,'Indian','Tamil',0),
('Bhavya Reddy','Female','9876500028','Salem','AB+','bhavya@gmail.com','1997-04-28','Married','Professor',159,54,'Indian',NULL,0),
('Dinesh Kumar','Male','9876500029','Karur','A+','dinesh@gmail.com','1998-05-29','Single',NULL,174,75,'Indian','Tamil',0),
('Reshma','Female','9876500030',NULL,'B+','reshma@gmail.com','1999-06-30','Married','Lawyer',162,57,'Indian','English',1),
('Arvind Raj','Male','9876500031','Chennai','O+','arvind@gmail.com','1991-01-11','Single','Engineer',170,66,'Indian','Tamil',0),
('Sowmya','Female','9876500032','Coimbatore','AB+','sowmya@gmail.com','1992-02-12','Married','Teacher',161,56,'Indian',NULL,0),
('Lokesh','Male','9876500033','Madurai','A-',NULL,'1993-03-13','Single','Doctor',173,71,'Indian','Tamil',0),
('Pavithra','Female','9876500034',NULL,'B-','pavi@gmail.com','1994-04-14','Married','Nurse',157,53,'Indian','Tamil',0),
('Yogesh','Male','9876500035','Trichy','O-','yogesh@gmail.com',NULL,'Single','Driver',177,79,'Indian','Hindi',1),
('Janani','Female','9876500036','Erode','AB-','janani@gmail.com','1995-05-16',NULL,'Designer',164,59,'Indian','Tamil',0),
('Madhan','Male','9876500037','Vellore','A+','madhan@gmail.com','1996-06-17','Single',NULL,172,69,'Indian','Tamil',0),
('Swetha','Female',NULL,'Tirunelveli','B+','swetha@gmail.com','1997-07-18','Married','Professor',160,55,'Indian','Tamil',0),
('Naveen','Male','9876500039','Karur',NULL,'naveen@gmail.com','1998-08-19','Single','Mechanic',175,76,'Indian','Malayalam',0),
('Harini','Female','9876500040','Thoothukudi','AB+','harini@gmail.com','1999-09-20','Married','Lawyer',162,58,NULL,'English',1),
('Ashwin Kumar','Male','9876500041','Chennai','A+','ashwin@gmail.com','1990-10-01','Single','Engineer',171,68,'Indian','Tamil',0),
('Preethi','Female','9876500042','Coimbatore','B+','preethi@gmail.com','1991-11-02','Married','Teacher',160,54,'Indian','Tamil',0),
('Vinoth Raj','Male',NULL,'Madurai','O+','vinoth@gmail.com','1992-12-03','Single','Doctor',173,73,'Indian','Tamil',0),
('Ramya','Female','9876500044',NULL,'AB+','ramya@gmail.com','1993-01-04','Married','Nurse',158,52,'Indian','Tamil',0),
('Sathish Kumar','Male','9876500045','Trichy',NULL,'sathish@gmail.com','1994-02-05','Single','Driver',176,78,'Indian','Tamil',1),
('Gayathri','Female','9876500046','Erode','B-','gayathri@gmail.com',NULL,'Married','Designer',163,57,'Indian','Tamil',0),
('Muthukumar','Male','9876500047','Vellore','O-','muthu@gmail.com','1996-04-07',NULL,'Developer',172,69,'Indian','Tamil',0),
('Revathi','Female','9876500048','Salem','AB-',NULL,'1997-05-08','Married',NULL,159,55,'Indian','Tamil',0),
('Prakash','Male','9876500049','Karur','A+','prakash@gmail.com','1998-06-09','Single','Mechanic',NULL,77,'Indian','Tamil',0),
('Monisha','Female','9876500050','Thoothukudi','B+','monisha@gmail.com','1999-07-10','Married','Lawyer',162,NULL,'Indian','English',1),
('Kavin','Male',NULL,'Chennai','O+','kavin@gmail.com','1990-08-11','Single','Engineer',170,66,NULL,'Tamil',0),
('Rithika','Female','9876500052','Coimbatore','AB+','rithika@gmail.com','1991-09-12','Married','Teacher',161,56,'Indian',NULL,0),
('Vimal','Male','9876500053','Madurai','A-',NULL,'1992-10-13','Single','Doctor',173,72,'Indian','Tamil',0),
('Akshaya','Female','9876500054',NULL,'B-','akshaya@gmail.com','1993-11-14','Married','Nurse',157,53,'Indian','Tamil',0),
('Bharath','Male','9876500055','Trichy','O-','bharath@gmail.com',NULL,'Single','Driver',177,80,'Indian','Hindi',1),
('Dharani','Female','9876500056','Erode','AB-','dharani@gmail.com','1995-01-16',NULL,'Designer',164,60,'Indian','Tamil',0),
('Jeeva','Male','9876500057','Vellore','A+','jeeva@gmail.com','1996-02-17','Single',NULL,172,70,'Indian','Tamil',0),
('Sindhu','Female',NULL,'Tirunelveli','B+','sindhu@gmail.com','1997-03-18','Married','Professor',160,56,'Indian','Tamil',0),
('Ranjith','Male','9876500059','Karur',NULL,'ranjith@gmail.com','1998-04-19','Single','Mechanic',175,75,'Indian','Malayalam',0),
('Abinaya','Female','9876500060','Thoothukudi','AB+','abinaya@gmail.com','1999-05-20','Married','Lawyer',162,58,NULL,'English',1),
('Ashwin Kumar','Male','9876500041','Chennai','A+','ashwin@gmail.com','1990-10-01','Single','Engineer',171,68,'Indian','Tamil',0),
('Preethi','Female','9876500042','Coimbatore','B+','preethi@gmail.com','1991-11-02','Married','Teacher',160,54,'Indian','Tamil',0),
('Vinoth Raj','Male',NULL,'Madurai','O+','vinoth@gmail.com','1992-12-03','Single','Doctor',173,73,'Indian','Tamil',0),
('Ramya','Female','9876500044',NULL,'AB+','ramya@gmail.com','1993-01-04','Married','Nurse',158,52,'Indian','Tamil',0),
('Sathish Kumar','Male','9876500045','Trichy',NULL,'sathish@gmail.com','1994-02-05','Single','Driver',176,78,'Indian','Tamil',1),
('Gayathri','Female','9876500046','Erode','B-','gayathri@gmail.com',NULL,'Married','Designer',163,57,'Indian','Tamil',0),
('Muthukumar','Male','9876500047','Vellore','O-','muthu@gmail.com','1996-04-07',NULL,'Developer',172,69,'Indian','Tamil',0),
('Revathi','Female','9876500048','Salem','AB-',NULL,'1997-05-08','Married',NULL,159,55,'Indian','Tamil',0),
('Prakash','Male','9876500049','Karur','A+','prakash@gmail.com','1998-06-09','Single','Mechanic',NULL,77,'Indian','Tamil',0),
('Monisha','Female','9876500050','Thoothukudi','B+','monisha@gmail.com','1999-07-10','Married','Lawyer',162,NULL,'Indian','English',1),
('Kavin','Male',NULL,'Chennai','O+','kavin@gmail.com','1990-08-11','Single','Engineer',170,66,NULL,'Tamil',0),
('Rithika','Female','9876500052','Coimbatore','AB+','rithika@gmail.com','1991-09-12','Married','Teacher',161,56,'Indian',NULL,0),
('Vimal','Male','9876500053','Madurai','A-',NULL,'1992-10-13','Single','Doctor',173,72,'Indian','Tamil',0),
('Akshaya','Female','9876500054',NULL,'B-','akshaya@gmail.com','1993-11-14','Married','Nurse',157,53,'Indian','Tamil',0),
('Bharath','Male','9876500055','Trichy','O-','bharath@gmail.com',NULL,'Single','Driver',177,80,'Indian','Hindi',1),
('Dharani','Female','9876500056','Erode','AB-','dharani@gmail.com','1995-01-16',NULL,'Designer',164,60,'Indian','Tamil',0),
('Jeeva','Male','9876500057','Vellore','A+','jeeva@gmail.com','1996-02-17','Single',NULL,172,70,'Indian','Tamil',0),
('Sindhu','Female',NULL,'Tirunelveli','B+','sindhu@gmail.com','1997-03-18','Married','Professor',160,56,'Indian','Tamil',0),
('Ranjith','Male','9876500059','Karur',NULL,'ranjith@gmail.com','1998-04-19','Single','Mechanic',175,75,'Indian','Malayalam',0),
('Abinaya','Female','9876500060','Thoothukudi','AB+','abinaya@gmail.com','1999-05-20','Married','Lawyer',162,58,NULL,'English',1),
('Surya Kumar','Male','9876500061','Chennai','A+','surya@gmail.com','1990-06-01','Single','Engineer',171,68,'Indian','Tamil',0),
('Anu Priya','Female','9876500062','Coimbatore','B+','anu@gmail.com','1991-07-02','Married','Teacher',160,54,'Indian','Tamil',0),
('Karthi','Male',NULL,'Madurai','O+','karthi@gmail.com','1992-08-03','Single','Doctor',173,73,'Indian','Tamil',0),
('Sharmila','Female','9876500064',NULL,'AB+','sharmila@gmail.com','1993-09-04','Married','Nurse',158,52,'Indian','Tamil',0),
('Rajesh','Male','9876500065','Trichy',NULL,'rajesh@gmail.com','1994-10-05','Single','Driver',176,78,'Indian','Tamil',1),
('Kavitha','Female','9876500066','Erode','B-','kavitha@gmail.com',NULL,'Married','Designer',163,57,'Indian','Tamil',0),
('Selvam','Male','9876500067','Vellore','O-','selvam@gmail.com','1996-12-07',NULL,'Developer',172,69,'Indian','Tamil',0),
('Uma Maheswari','Female','9876500068','Salem','AB-',NULL,'1997-01-08','Married',NULL,159,55,'Indian','Tamil',0),
('Mohan','Male','9876500069','Karur','A+','mohan@gmail.com','1998-02-09','Single','Mechanic',NULL,77,'Indian','Tamil',0),
('Priyanka','Female','9876500070','Thoothukudi','B+','priyanka@gmail.com','1999-03-10','Married','Lawyer',162,NULL,'Indian','English',1),
('Arul','Male',NULL,'Chennai','O+','arul@gmail.com','1990-04-11','Single','Engineer',170,66,NULL,'Tamil',0),
('Nisha','Female','9876500072','Coimbatore','AB+','nisha@gmail.com','1991-05-12','Married','Teacher',161,56,'Indian',NULL,0),
('Senthil','Male','9876500073','Madurai','A-',NULL,'1992-06-13','Single','Doctor',173,72,'Indian','Tamil',0),
('Deepa','Female','9876500074',NULL,'B-','deepa@gmail.com','1993-07-14','Married','Nurse',157,53,'Indian','Tamil',0),
('Hari','Male','9876500075','Trichy','O-','hari@gmail.com',NULL,'Single','Driver',177,80,'Indian','Hindi',1),
('Subiksha','Female','9876500076','Erode','AB-','subiksha@gmail.com','1995-09-16',NULL,'Designer',164,60,'Indian','Tamil',0),
('Pradeep','Male','9876500077','Vellore','A+','pradeep@gmail.com','1996-10-17','Single',NULL,172,70,'Indian','Tamil',0),
('Keerthi','Female',NULL,'Tirunelveli','B+','keerthi@gmail.com','1997-11-18','Married','Professor',160,56,'Indian','Tamil',0),
('Siva Kumar','Male','9876500079','Karur',NULL,'siva@gmail.com','1998-12-19','Single','Mechanic',175,75,'Indian','Malayalam',0),
('Aarthi','Female','9876500080','Thoothukudi','AB+','aarthi@gmail.com','1999-01-20','Married','Lawyer',162,58,NULL,'English',1),
('Raghu','Male','9876500081','Chennai','A+','raghu@gmail.com','1990-02-01','Single','Engineer',171,67,'Indian','Tamil',0),
('Madhumitha','Female','9876500082','Coimbatore','B+','madhu@gmail.com','1991-03-02','Married','Teacher',160,55,'Indian','Tamil',0),
('Aravind','Male',NULL,'Madurai','O+','aravind@gmail.com','1992-04-03','Single','Doctor',173,72,'Indian','Tamil',0),
('Nandita','Female','9876500084',NULL,'AB+','nandita@gmail.com','1993-05-04','Married','Nurse',158,53,'Indian','Tamil',0),
('Vignesh','Male','9876500085','Trichy',NULL,'vignesh@gmail.com','1994-06-05','Single','Driver',176,77,'Indian','Tamil',1),
('Sangeetha','Female','9876500086','Erode','B-','sangeetha@gmail.com',NULL,'Married','Designer',163,58,'Indian','Tamil',0),
('Dharun','Male','9876500087','Vellore','O-','dharun@gmail.com','1996-08-07',NULL,'Developer',172,69,'Indian','Tamil',0),
('Pavithra Devi','Female','9876500088','Salem','AB-',NULL,'1997-09-08','Married',NULL,159,54,'Indian','Tamil',0),
('Sathya','Male','9876500089','Karur','A+','sathya@gmail.com','1998-10-09','Single','Mechanic',NULL,76,'Indian','Tamil',0),
('Renu','Female','9876500090','Thoothukudi','B+','renu@gmail.com','1999-11-10','Married','Lawyer',162,NULL,'Indian','English',1),
('Naren','Male',NULL,'Chennai','O+','naren@gmail.com','1990-12-11','Single','Engineer',170,66,NULL,'Tamil',0),
('Vaishnavi','Female','9876500092','Coimbatore','AB+','vaishu@gmail.com','1991-01-12','Married','Teacher',161,56,'Indian',NULL,0),
('Koushik','Male','9876500093','Madurai','A-',NULL,'1992-02-13','Single','Doctor',173,71,'Indian','Tamil',0),
('Rekha','Female','9876500094',NULL,'B-','rekha@gmail.com','1993-03-14','Married','Nurse',157,53,'Indian','Tamil',0),
('Tharun','Male','9876500095','Trichy','O-','tharun@gmail.com',NULL,'Single','Driver',177,79,'Indian','Hindi',1),
('Bhavana','Female','9876500096','Erode','AB-','bhavana@gmail.com','1995-05-16',NULL,'Designer',164,59,'Indian','Tamil',0),
('Manikandan','Male','9876500097','Vellore','A+','mani@gmail.com','1996-06-17','Single',NULL,172,68,'Indian','Tamil',0),
('Ishwarya','Female',NULL,'Tirunelveli','B+','ishwarya@gmail.com','1997-07-18','Married','Professor',160,55,'Indian','Tamil',0),
('Santhosh','Male','9876500099','Karur',NULL,'santhosh@gmail.com','1998-08-19','Single','Mechanic',175,74,'Indian','Malayalam',0),
('Yamini','Female','9876500100','Thoothukudi','AB+','yamini@gmail.com','1999-09-20','Married','Lawyer',162,58,NULL,'English',1),
('Adithya','Male','9876500101','Chennai','A+','adithya@gmail.com','1990-10-01','Single','Engineer',171,68,'Indian','Tamil',0),
('Roshini','Female','9876500102','Coimbatore','B+','roshini@gmail.com','1991-11-02','Married','Teacher',160,54,'Indian','Tamil',0),
('Kiran','Male',NULL,'Madurai','O+','kiran@gmail.com','1992-12-03','Single','Doctor',173,73,'Indian','Tamil',0),
('Monica','Female','9876500104',NULL,'AB+','monica@gmail.com','1993-01-04','Married','Nurse',158,52,'Indian','Tamil',0),
('Gautham','Male','9876500105','Trichy',NULL,'gautham@gmail.com','1994-02-05','Single','Driver',176,78,'Indian','Tamil',1),
('Haritha','Female','9876500106','Erode','B-','haritha@gmail.com',NULL,'Married','Designer',163,57,'Indian','Tamil',0),
('Lokesh','Male','9876500107','Vellore','O-','lokesh@gmail.com','1996-04-07',NULL,'Developer',172,69,'Indian','Tamil',0),
('Mithra','Female','9876500108','Salem','AB-',NULL,'1997-05-08','Married',NULL,159,55,'Indian','Tamil',0),
('Rakesh','Male','9876500109','Karur','A+','rakesh@gmail.com','1998-06-09','Single','Mechanic',NULL,77,'Indian','Tamil',0),
('Anusha','Female','9876500110','Thoothukudi','B+','anusha@gmail.com','1999-07-10','Married','Lawyer',162,NULL,'Indian','English',1),
('Murali','Male',NULL,'Chennai','O+','murali@gmail.com','1990-08-11','Single','Engineer',170,66,NULL,'Tamil',0),
('Shreya','Female','9876500112','Coimbatore','AB+','shreya@gmail.com','1991-09-12','Married','Teacher',161,56,'Indian',NULL,0),
('Balaji','Male','9876500113','Madurai','A-',NULL,'1992-10-13','Single','Doctor',173,72,'Indian','Tamil',0),
('Kavya','Female','9876500114',NULL,'B-','kavya@gmail.com','1993-11-14','Married','Nurse',157,53,'Indian','Tamil',0),
('Vasanth','Male','9876500115','Trichy','O-','vasanth@gmail.com',NULL,'Single','Driver',177,80,'Indian','Hindi',1),
('Shruthi','Female','9876500116','Erode','AB-','shruthi@gmail.com','1995-01-16',NULL,'Designer',164,60,'Indian','Tamil',0),
('Ragul','Male','9876500117','Vellore','A+','ragul@gmail.com','1996-02-17','Single',NULL,172,70,'Indian','Tamil',0),
('Nivetha','Female',NULL,'Tirunelveli','B+','nivetha2@gmail.com','1997-03-18','Married','Professor',160,56,'Indian','Tamil',0),
('Dilip','Male','9876500119','Karur',NULL,'dilip@gmail.com','1998-04-19','Single','Mechanic',175,75,'Indian','Malayalam',0),
('Sanjana','Female','9876500120','Thoothukudi','AB+','sanjana@gmail.com','1999-05-20','Married','Lawyer',162,58,NULL,'English',1),
('Akash','Male','9876500121','Chennai','A+','akash@gmail.com','1990-01-21','Single','Engineer',170,65,'Indian','Tamil',0),
('Neha','Female','9876500122','Coimbatore','B+','neha@gmail.com','1991-02-22','Married','Teacher',160,55,'Indian','Hindi',0),
('Pranav','Male',NULL,'Madurai','O+','pranav@gmail.com','1992-03-23','Single','Doctor',172,70,'Indian','Tamil',0),
('Ritika','Female','9876500124',NULL,'AB+','ritika@gmail.com','1993-04-24','Married','Nurse',158,52,'Indian','Hindi',0),
('Kishan','Male','9876500125','Trichy',NULL,'kishan@gmail.com','1994-05-25','Single','Driver',175,75,'Indian','Tamil',1),
('Meghana','Female','9876500126','Erode','B-','meghana@gmail.com',NULL,'Married','Designer',162,58,'Indian','Telugu',0),
('Arjun','Male','9876500127','Vellore','O-','arjun@gmail.com','1996-07-27',NULL,'Developer',171,68,'Indian','Tamil',0),
('Pavani','Female','9876500128','Salem','AB-',NULL,'1997-08-28','Married',NULL,159,54,'Indian','Tamil',0),
('Nitin','Male','9876500129','Karur','A+','nitin@gmail.com','1998-09-29','Single','Mechanic',NULL,78,'Indian','Hindi',0),
('Lavanya','Female','9876500130','Thoothukudi','B+','lavanya@gmail.com','1999-10-30','Married','Lawyer',163,NULL,'Indian','Tamil',1),
('Kamal','Male',NULL,'Chennai','O+','kamal@gmail.com','1990-11-11','Single','Engineer',170,66,NULL,'Tamil',0),
('Suhasini','Female','9876500132','Coimbatore','AB+','suhasini@gmail.com','1991-12-12','Married','Teacher',161,56,'Indian',NULL,0),
('Magesh','Male','9876500133','Madurai','A-',NULL,'1992-01-13','Single','Doctor',173,71,'Indian','Tamil',0),
('Anitha','Female','9876500134',NULL,'B-','anitha@gmail.com','1993-02-14','Married','Nurse',157,53,'Indian','Tamil',0),
('Dharshan','Male','9876500135','Trichy','O-','dharshan@gmail.com',NULL,'Single','Driver',177,79,'Indian','Hindi',1),
('Bhavani','Female','9876500136','Erode','AB-','bhavani@gmail.com','1995-04-16',NULL,'Designer',164,59,'Indian','Tamil',0),
('Rohith','Male','9876500137','Vellore','A+','rohith@gmail.com','1996-05-17','Single',NULL,172,69,'Indian','Tamil',0),
('Shobana','Female',NULL,'Tirunelveli','B+','shobana@gmail.com','1997-06-18','Married','Professor',160,55,'Indian','Tamil',0),
('Ashok','Male','9876500139','Karur',NULL,'ashok@gmail.com','1998-07-19','Single','Mechanic',175,76,'Indian','Malayalam',0),
('Nirmala','Female','9876500140','Thoothukudi','AB+','nirmala@gmail.com','1999-08-20','Married','Lawyer',162,58,NULL,'English',1),
('Vikram','Male','9876500141','Chennai','A+','vikram@gmail.com','1990-09-21','Single','Engineer',171,67,'Indian','Tamil',0),
('Ranjani','Female',NULL,'Coimbatore','B+','ranjani@gmail.com','1991-10-22','Married','Teacher',160,55,'Indian','Tamil',0),
('Karthikeyan','Male','9876500143',NULL,'O+','karthikeyan@gmail.com','1992-11-23','Single','Doctor',173,72,'Indian','Tamil',0),
('Divyabharathi','Female','9876500144','Madurai',NULL,NULL,'1993-12-24','Married','Nurse',158,53,'Indian','Tamil',0),
('Sanjay','Male','9876500145','Trichy','A-','sanjay@gmail.com',NULL,'Single','Driver',176,77,'Indian','Tamil',1),
('Aparna','Female','9876500146','Erode','B-','aparna@gmail.com','1995-02-26',NULL,'Designer',163,58,NULL,'Tamil',0),
('Jagan','Male',NULL,'Vellore','O-','jagan@gmail.com','1996-03-27','Single','Developer',172,NULL,'Indian','Tamil',0),
('Krithika','Female','9876500148','Salem','AB+','krithika@gmail.com','1997-04-28','Married','Professor',159,54,'Indian',NULL,0),
('Praveenraj','Male','9876500149','Karur','A+','praveenraj@gmail.com','1998-05-29','Single',NULL,174,75,'Indian','Tamil',0),
('Hemalatha','Female','9876500150',NULL,'B+','hema@gmail.com','1999-06-30','Married','Lawyer',162,57,'Indian','Tamil',1);

select * from Patients;

-- Insert patient_history table data
INSERT INTO Patient_History
(patient_id,disease,surgery_details,allergies,notes,chronic_diseases,smoking_status,alcohol_usage,previous_medications,vaccination_details)
VALUES
(1,'Diabetes','Appendix Surgery','Dust Allergy','Regular checkup needed','Diabetes','No','Occasionally','Metformin','COVID Vaccine'),
(2,'Hypertension',NULL,'Penicillin','BP monitoring required','High BP','No','No','Amlodipine','Hepatitis B'),
(3,'Asthma','Sinus Surgery',NULL,'Carry inhaler','Asthma','No','Occasionally','Asthalin','COVID Vaccine'),
(4,'Migraine',NULL,'Pollen Allergy','Avoid stress',NULL,'No','No','Paracetamol','Flu Vaccine'),
(5,'Kidney Stone','Kidney Stone Removal','Seafood Allergy','Drink more water',NULL,'Yes','Occasionally','Pain Killers','COVID Vaccine'),
(6,'Arthritis',NULL,NULL,'Physiotherapy advised','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(7,'Heart Disease','Bypass Surgery','Dust Allergy','Monthly ECG required','Heart Disease','Yes','Yes','Aspirin','COVID Vaccine'),
(8,'Fever',NULL,NULL,'Rest for one week',NULL,'No','No','Dolo 650','Typhoid Vaccine'),
(9,'Tuberculosis',NULL,'Smoke Allergy','Isolation required','TB','Yes','No','Rifampicin','BCG'),
(10,'Cancer','Tumor Removal','Medicine Allergy','Chemotherapy ongoing','Cancer','No','No','Chemotherapy Drugs','COVID Vaccine'),
(11,'Diabetes',NULL,NULL,'Sugar control needed','Diabetes','No','Occasionally','Insulin','COVID Vaccine'),
(12,'Hypertension','Heart Surgery','Dust Allergy','Avoid oily food','High BP','No','No','Telmisartan','Hepatitis B'),
(13,'Asthma',NULL,NULL,'Breathing exercises advised','Asthma','No','Occasionally','Inhaler','Flu Vaccine'),
(14,'Migraine',NULL,'Pollen Allergy','Proper sleep required',NULL,'No','No','Crocin','COVID Vaccine'),
(15,'Kidney Stone','Stone Removal',NULL,'Drink ORS frequently',NULL,'Yes','Yes','Pain Killers','Typhoid Vaccine'),
(16,'Arthritis',NULL,'Cold Allergy','Joint pain treatment','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(17,'Heart Disease','Angioplasty','Penicillin','Regular BP check','Heart Disease','Yes','Occasionally','Clopidogrel','COVID Vaccine'),
(18,'Fever',NULL,NULL,'Hydration needed',NULL,'No','No','Paracetamol','Flu Vaccine'),
(19,'Tuberculosis',NULL,'Dust Allergy','Mask compulsory','TB','Yes','No','Rifampicin','BCG'),
(20,'Cancer','Chemotherapy',NULL,'Stage 2 cancer','Cancer','No','No','Cancer Medicines','COVID Vaccine'),
(21,'Diabetes',NULL,'Food Allergy','Diet control required','Diabetes','No','Occasionally','Metformin','COVID Vaccine'),
(22,'Hypertension',NULL,NULL,'Avoid stress','High BP','No','No','Amlodipine','Flu Vaccine'),
(23,'Asthma','Lung Surgery','Dust Allergy','Use inhaler daily','Asthma','No','Occasionally','Asthalin','COVID Vaccine'),
(24,'Migraine',NULL,NULL,'Neurology consultation advised',NULL,'No','No','Dolo 650','Hepatitis B'),
(25,'Kidney Stone','Laser Surgery','Seafood Allergy','Kidney monitoring needed',NULL,'Yes','Yes','Pain Killers','COVID Vaccine'),
(26,'Arthritis',NULL,NULL,'Exercise regularly','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(27,'Heart Disease','Bypass Surgery','Medicine Allergy','Heart monitoring needed','Heart Disease','Yes','Yes','Aspirin','COVID Vaccine'),
(28,'Fever',NULL,NULL,'Bed rest advised',NULL,'No','No','Paracetamol','Typhoid Vaccine'),
(29,'Tuberculosis',NULL,'Smoke Allergy','Regular scan needed','TB','Yes','No','Rifampicin','BCG'),
(30,'Cancer','Tumor Surgery',NULL,'Chemotherapy completed','Cancer','No','Occasionally','Cancer Medicines','COVID Vaccine'),
(31,'Diabetes',NULL,'Dust Allergy','Routine sugar test','Diabetes','No','Occasionally','Metformin','COVID Vaccine'),
(32,'Hypertension','Heart Valve Surgery',NULL,'Monitor BP regularly','High BP','No','No','Telmisartan','Flu Vaccine'),
(33,'Asthma',NULL,'Pollen Allergy','Breathing issue during winter','Asthma','No','Occasionally','Inhaler','COVID Vaccine'),
(34,'Migraine',NULL,NULL,'Severe headache at night',NULL,'No','No','Crocin','Hepatitis B'),
(35,'Kidney Stone','Stone Removal Surgery','Seafood Allergy','Drink plenty of water',NULL,'Yes','Yes','Pain Killers','COVID Vaccine'),
(36,'Arthritis',NULL,NULL,'Joint pain increased','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(37,'Heart Disease','Angioplasty','Medicine Allergy','Monthly ECG check','Heart Disease','Yes','Occasionally','Aspirin','COVID Vaccine'),
(38,'Fever',NULL,NULL,'High fever for 3 days',NULL,'No','No','Paracetamol','Typhoid Vaccine'),
(39,'Tuberculosis',NULL,'Dust Allergy','Chest scan required','TB','Yes','No','Rifampicin','BCG'),
(40,'Cancer','Chemotherapy',NULL,'Cancer stage 1','Cancer','No','No','Cancer Medicines','COVID Vaccine'),
(41,'Diabetes',NULL,'Food Allergy','Strict diet required','Diabetes','No','Occasionally','Insulin','COVID Vaccine'),
(42,'Hypertension',NULL,NULL,'BP slightly high','High BP','No','No','Amlodipine','Flu Vaccine'),
(43,'Asthma','Sinus Surgery','Dust Allergy','Use inhaler regularly','Asthma','No','Occasionally','Asthalin','COVID Vaccine'),
(44,'Migraine',NULL,NULL,'Need proper sleep',NULL,'No','No','Dolo 650','Hepatitis B'),
(45,'Kidney Stone','Laser Surgery',NULL,'Pain in lower abdomen',NULL,'Yes','Yes','Pain Killers','COVID Vaccine'),
(46,'Arthritis',NULL,'Cold Allergy','Walking difficulty','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(47,'Heart Disease','Bypass Surgery','Penicillin','Regular treatment required','Heart Disease','Yes','Yes','Clopidogrel','COVID Vaccine'),
(48,'Fever',NULL,NULL,'Seasonal fever',NULL,'No','No','Paracetamol','Typhoid Vaccine'),
(49,'Tuberculosis',NULL,'Smoke Allergy','Daily medication required','TB','Yes','No','Rifampicin','BCG'),
(50,'Cancer','Tumor Surgery',NULL,'Recovery stage','Cancer','No','Occasionally','Cancer Medicines','COVID Vaccine'),
(51,'Diabetes',NULL,'Dust Allergy','Sugar level fluctuating','Diabetes','No','Occasionally','Metformin','COVID Vaccine'),
(52,'Hypertension','Bypass Surgery',NULL,'Frequent BP check required','High BP','No','No','Amlodipine','Flu Vaccine'),
(53,'Asthma',NULL,'Pollen Allergy','Breathing difficulty at night','Asthma','No','Occasionally','Inhaler','COVID Vaccine'),
(54,'Migraine',NULL,NULL,'Recurring migraine attacks',NULL,'No','No','Crocin','Hepatitis B'),
(55,'Kidney Stone','Stone Surgery','Seafood Allergy','Pain during urination',NULL,'Yes','Yes','Pain Killers','COVID Vaccine'),
(56,'Arthritis',NULL,NULL,'Joint stiffness noticed','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(57,'Heart Disease','Angioplasty','Medicine Allergy','Monthly heart monitoring','Heart Disease','Yes','Occasionally','Aspirin','COVID Vaccine'),
(58,'Fever',NULL,NULL,'Viral fever symptoms',NULL,'No','No','Paracetamol','Typhoid Vaccine'),
(59,'Tuberculosis',NULL,'Dust Allergy','Chest pain reported','TB','Yes','No','Rifampicin','BCG'),
(60,'Cancer','Chemotherapy',NULL,'Under observation','Cancer','No','No','Cancer Medicines','COVID Vaccine'),
(61,'Diabetes',NULL,'Food Allergy','Insulin dosage increased','Diabetes','No','Occasionally','Insulin','COVID Vaccine'),
(62,'Hypertension',NULL,NULL,'Low salt diet advised','High BP','No','No','Telmisartan','Flu Vaccine'),
(63,'Asthma','Lung Surgery','Dust Allergy','Avoid cold weather','Asthma','No','Occasionally','Asthalin','COVID Vaccine'),
(64,'Migraine',NULL,NULL,'Stress related headache',NULL,'No','No','Dolo 650','Hepatitis B'),
(65,'Kidney Stone','Laser Treatment',NULL,'Hydration important',NULL,'Yes','Yes','Pain Killers','COVID Vaccine'),
(66,'Arthritis',NULL,'Cold Allergy','Physiotherapy suggested','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(67,'Heart Disease','Heart Surgery','Penicillin','Cardiology review pending','Heart Disease','Yes','Yes','Clopidogrel','COVID Vaccine'),
(68,'Fever',NULL,NULL,'Rest and hydration advised',NULL,'No','No','Paracetamol','Typhoid Vaccine'),
(69,'Tuberculosis',NULL,'Smoke Allergy','Continuous medication needed','TB','Yes','No','Rifampicin','BCG'),
(70,'Cancer','Tumor Removal',NULL,'Post surgery recovery','Cancer','No','Occasionally','Cancer Medicines','COVID Vaccine'),
(71,'Diabetes',NULL,'Dust Allergy','Routine diabetes checkup','Diabetes','No','Occasionally','Metformin','COVID Vaccine'),
(72,'Hypertension','Valve Surgery',NULL,'BP under observation','High BP','No','No','Amlodipine','Flu Vaccine'),
(73,'Asthma',NULL,'Pollen Allergy','Breathing issue while running','Asthma','No','Occasionally','Inhaler','COVID Vaccine'),
(74,'Migraine',NULL,NULL,'Frequent headache complaints',NULL,'No','No','Crocin','Hepatitis B'),
(75,'Kidney Stone','Stone Removal Surgery','Seafood Allergy','Kidney pain observed',NULL,'Yes','Yes','Pain Killers','COVID Vaccine'),
(76,'Arthritis',NULL,NULL,'Difficulty climbing stairs','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(77,'Heart Disease','Bypass Surgery','Medicine Allergy','ECG every month','Heart Disease','Yes','Occasionally','Aspirin','COVID Vaccine'),
(78,'Fever',NULL,NULL,'Mild fever symptoms',NULL,'No','No','Paracetamol','Typhoid Vaccine'),
(79,'Tuberculosis',NULL,'Dust Allergy','Regular chest scan needed','TB','Yes','No','Rifampicin','BCG'),
(80,'Cancer','Chemotherapy',NULL,'Under cancer treatment','Cancer','No','No','Cancer Medicines','COVID Vaccine'),
(81,'Diabetes',NULL,'Food Allergy','Blood sugar slightly high','Diabetes','No','Occasionally','Insulin','COVID Vaccine'),
(82,'Hypertension',NULL,NULL,'Daily BP monitoring','High BP','No','No','Telmisartan','Flu Vaccine'),
(83,'Asthma','Sinus Surgery','Dust Allergy','Avoid smoke exposure','Asthma','No','Occasionally','Asthalin','COVID Vaccine'),
(84,'Migraine',NULL,NULL,'Sleeping disorder noted',NULL,'No','No','Dolo 650','Hepatitis B'),
(85,'Kidney Stone','Laser Surgery',NULL,'Frequent hydration advised',NULL,'Yes','Yes','Pain Killers','COVID Vaccine'),
(86,'Arthritis',NULL,'Cold Allergy','Joint swelling observed','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(87,'Heart Disease','Heart Surgery','Penicillin','Follow-up after surgery','Heart Disease','Yes','Yes','Clopidogrel','COVID Vaccine'),
(88,'Fever',NULL,NULL,'Seasonal viral infection',NULL,'No','No','Paracetamol','Typhoid Vaccine'),
(89,'Tuberculosis',NULL,'Smoke Allergy','Lung monitoring required','TB','Yes','No','Rifampicin','BCG'),
(90,'Cancer','Tumor Surgery',NULL,'Recovery progressing well','Cancer','No','Occasionally','Cancer Medicines','COVID Vaccine'),
(91,'Diabetes',NULL,'Dust Allergy','Regular insulin monitoring','Diabetes','No','Occasionally','Metformin','COVID Vaccine'),
(92,'Hypertension','Heart Surgery',NULL,'BP stable with medication','High BP','No','No','Amlodipine','Flu Vaccine'),
(93,'Asthma',NULL,'Pollen Allergy','Breathing improved after treatment','Asthma','No','Occasionally','Inhaler','COVID Vaccine'),
(94,'Migraine',NULL,NULL,'Headache triggered by stress',NULL,'No','No','Crocin','Hepatitis B'),
(95,'Kidney Stone','Stone Removal','Seafood Allergy','Kidney function normal',NULL,'Yes','Yes','Pain Killers','COVID Vaccine'),
(96,'Arthritis',NULL,NULL,'Morning stiffness present','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(97,'Heart Disease','Angioplasty','Medicine Allergy','Cardiology follow-up needed','Heart Disease','Yes','Occasionally','Aspirin','COVID Vaccine'),
(98,'Fever',NULL,NULL,'Body pain and fever',NULL,'No','No','Paracetamol','Typhoid Vaccine'),
(99,'Tuberculosis',NULL,'Dust Allergy','Medication course ongoing','TB','Yes','No','Rifampicin','BCG'),
(100,'Cancer','Chemotherapy',NULL,'Patient responding to treatment','Cancer','No','No','Cancer Medicines','COVID Vaccine'),
(101,'Diabetes',NULL,'Food Allergy','Sugar levels controlled','Diabetes','No','Occasionally','Insulin','COVID Vaccine'),
(102,'Hypertension',NULL,NULL,'Avoid stress and salt','High BP','No','No','Telmisartan','Flu Vaccine'),
(103,'Asthma','Sinus Surgery','Dust Allergy','Breathing normal now','Asthma','No','Occasionally','Asthalin','COVID Vaccine'),
(104,'Migraine',NULL,NULL,'Migraine episodes reduced',NULL,'No','No','Dolo 650','Hepatitis B'),
(105,'Kidney Stone','Laser Surgery',NULL,'Hydration maintained',NULL,'Yes','Yes','Pain Killers','COVID Vaccine'),
(106,'Arthritis',NULL,'Cold Allergy','Regular exercise advised','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(107,'Heart Disease','Bypass Surgery','Penicillin','Recovery under observation','Heart Disease','Yes','Yes','Clopidogrel','COVID Vaccine'),
(108,'Fever',NULL,NULL,'Fever reduced after medication',NULL,'No','No','Paracetamol','Typhoid Vaccine'),
(109,'Tuberculosis',NULL,'Smoke Allergy','Chest condition improving','TB','Yes','No','Rifampicin','BCG'),
(110,'Cancer','Tumor Surgery',NULL,'Post operation recovery','Cancer','No','Occasionally','Cancer Medicines','COVID Vaccine'),
(111,'Diabetes',NULL,'Dust Allergy','Insulin dose adjusted','Diabetes','No','Occasionally','Metformin','COVID Vaccine'),
(112,'Hypertension','Valve Surgery',NULL,'Regular BP check advised','High BP','No','No','Amlodipine','Flu Vaccine'),
(113,'Asthma',NULL,'Pollen Allergy','Avoid polluted areas','Asthma','No','Occasionally','Inhaler','COVID Vaccine'),
(114,'Migraine',NULL,NULL,'Sleep cycle affected',NULL,'No','No','Crocin','Hepatitis B'),
(115,'Kidney Stone','Stone Surgery','Seafood Allergy','Pain reduced significantly',NULL,'Yes','Yes','Pain Killers','COVID Vaccine'),
(116,'Arthritis',NULL,NULL,'Joint mobility improving','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(117,'Heart Disease','Heart Surgery','Medicine Allergy','Regular ECG scheduled','Heart Disease','Yes','Occasionally','Aspirin','COVID Vaccine'),
(118,'Fever',NULL,NULL,'Seasonal fever symptoms',NULL,'No','No','Paracetamol','Typhoid Vaccine'),
(119,'Tuberculosis',NULL,'Dust Allergy','Continue medication for 6 months','TB','Yes','No','Rifampicin','BCG'),
(120,'Cancer','Chemotherapy',NULL,'Condition stable','Cancer','No','No','Cancer Medicines','COVID Vaccine'),
(121,'Diabetes',NULL,'Dust Allergy','Blood sugar under control','Diabetes','No','Occasionally','Metformin','COVID Vaccine'),
(122,'Hypertension','Heart Valve Surgery',NULL,'BP slightly elevated','High BP','No','No','Amlodipine','Flu Vaccine'),
(123,'Asthma',NULL,'Pollen Allergy','Breathing stable with inhaler','Asthma','No','Occasionally','Inhaler','COVID Vaccine'),
(124,'Migraine',NULL,NULL,'Migraine frequency decreased',NULL,'No','No','Crocin','Hepatitis B'),
(125,'Kidney Stone','Stone Removal Surgery','Seafood Allergy','No pain after surgery',NULL,'Yes','Yes','Pain Killers','COVID Vaccine'),
(126,'Arthritis',NULL,NULL,'Joint pain manageable','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(127,'Heart Disease','Angioplasty','Medicine Allergy','Routine heart monitoring','Heart Disease','Yes','Occasionally','Aspirin','COVID Vaccine'),
(128,'Fever',NULL,NULL,'Recovered from viral fever',NULL,'No','No','Paracetamol','Typhoid Vaccine'),
(129,'Tuberculosis',NULL,'Dust Allergy','Chest X-ray advised','TB','Yes','No','Rifampicin','BCG'),
(130,'Cancer','Chemotherapy',NULL,'Treatment progressing','Cancer','No','No','Cancer Medicines','COVID Vaccine'),
(131,'Diabetes',NULL,'Food Allergy','Diet chart updated','Diabetes','No','Occasionally','Insulin','COVID Vaccine'),
(132,'Hypertension',NULL,NULL,'Salt intake reduced','High BP','No','No','Telmisartan','Flu Vaccine'),
(133,'Asthma','Sinus Surgery','Dust Allergy','Avoid cold drinks','Asthma','No','Occasionally','Asthalin','COVID Vaccine'),
(134,'Migraine',NULL,NULL,'Stress management advised',NULL,'No','No','Dolo 650','Hepatitis B'),
(135,'Kidney Stone','Laser Surgery',NULL,'Hydration level improved',NULL,'Yes','Yes','Pain Killers','COVID Vaccine'),
(136,'Arthritis',NULL,'Cold Allergy','Regular physiotherapy needed','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(137,'Heart Disease','Bypass Surgery','Penicillin','Heart condition stable','Heart Disease','Yes','Yes','Clopidogrel','COVID Vaccine'),
(138,'Fever',NULL,NULL,'Mild infection symptoms',NULL,'No','No','Paracetamol','Typhoid Vaccine'),
(139,'Tuberculosis',NULL,'Smoke Allergy','Medication effectiveness improving','TB','Yes','No','Rifampicin','BCG'),
(140,'Cancer','Tumor Surgery',NULL,'Post surgery monitoring','Cancer','No','Occasionally','Cancer Medicines','COVID Vaccine'),
(141,'Diabetes',NULL,'Dust Allergy','Regular glucose testing','Diabetes','No','Occasionally','Metformin','COVID Vaccine'),
(142,'Hypertension','Heart Surgery',NULL,'BP maintained properly','High BP','No','No','Amlodipine','Flu Vaccine'),
(143,'Asthma',NULL,'Pollen Allergy','Inhaler usage reduced','Asthma','No','Occasionally','Inhaler','COVID Vaccine'),
(144,'Migraine',NULL,NULL,'Improved sleep pattern',NULL,'No','No','Crocin','Hepatitis B'),
(145,'Kidney Stone','Stone Surgery','Seafood Allergy','Pain completely reduced',NULL,'Yes','Yes','Pain Killers','COVID Vaccine'),
(146,'Arthritis',NULL,NULL,'Joint flexibility improved','Arthritis','No','No','Ibuprofen','Flu Vaccine'),
(147,'Heart Disease','Angioplasty','Medicine Allergy','Regular checkup advised','Heart Disease','Yes','Occasionally','Aspirin','COVID Vaccine'),
(148,'Fever',NULL,NULL,'Recovered fully',NULL,'No','No','Paracetamol','Typhoid Vaccine'),
(149,'Tuberculosis',NULL,'Dust Allergy','Continue medications regularly','TB','Yes','No','Rifampicin','BCG'),
(150,'Cancer','Chemotherapy',NULL,'Patient condition stable','Cancer','No','No','Cancer Medicines','COVID Vaccine');

select * from Patient_History;

-- Insert Patient_Insurance
INSERT INTO Patient_Insurance
(insurance_id,patient_id,provider_name,policy_number,coverage_amount,expiry_date,insurance_type,issue_date,agent_name,contact_number,claim_limit)
VALUES
(1,1,'Star Health','POL1001',500000,'2027-01-10','Health','2024-01-10','Ramesh','9876502001',450000),
(2,2,'HDFC Ergo','POL1002',300000,'2026-11-15','Family','2023-11-15','Suresh','9876502002',250000),
(3,3,'ICICI Lombard','POL1003',450000,'2027-03-12','Health','2024-03-12','Karthik','9876502003',400000),
(4,4,'Care Insurance','POL1004',600000,'2028-05-18','Premium','2025-05-18','Vignesh','9876502004',550000),
(5,5,'Star Health','POL1005',350000,'2026-08-20','Health','2023-08-20','Prabhu','9876502005',300000),
(6,6,'Niva Bupa','POL1006',700000,'2028-09-11','Family','2025-09-11','Arun','9876502006',650000),
(7,7,'Manipal Cigna','POL1007',400000,'2027-02-14','Health','2024-02-14','Lokesh','9876502007',350000),
(8,8,'HDFC Ergo','POL1008',250000,'2026-04-22','Basic','2023-04-22','Rajesh','9876502008',200000),
(9,9,'Care Insurance','POL1009',550000,'2028-07-30','Premium','2025-07-30','Hari','9876502009',500000),
(10,10,'ICICI Lombard','POL1010',450000,'2027-06-16','Health','2024-06-16','Dinesh','9876502010',400000),
(11,11,'Star Health','POL1011',500000,'2027-01-19','Health','2024-01-19','Raghu','9876502011',450000),
(12,12,'HDFC Ergo','POL1012',300000,'2026-12-11','Family','2023-12-11','Mohan','9876502012',250000),
(13,13,'ICICI Lombard','POL1013',450000,'2027-03-25','Health','2024-03-25','Naveen','9876502013',400000),
(14,14,'Care Insurance','POL1014',650000,'2028-05-09','Premium','2025-05-09','Vasu','9876502014',600000),
(15,15,'Star Health','POL1015',350000,'2026-08-17','Health','2023-08-17','Ajith','9876502015',300000),
(16,16,'Niva Bupa','POL1016',700000,'2028-09-28','Family','2025-09-28','Sathish','9876502016',650000),
(17,17,'Manipal Cigna','POL1017',400000,'2027-02-07','Health','2024-02-07','Kumar','9876502017',350000),
(18,18,'HDFC Ergo','POL1018',250000,'2026-04-03','Basic','2023-04-03','Bala','9876502018',200000),
(19,19,'Care Insurance','POL1019',550000,'2028-07-12','Premium','2025-07-12','Santhosh','9876502019',500000),
(20,20,'ICICI Lombard','POL1020',450000,'2027-06-21','Health','2024-06-21','Ravi','9876502020',400000),
(21,21,'Star Health','POL1021',500000,'2027-02-10','Health','2024-02-10','Manoj','9876502021',450000),
(22,22,'HDFC Ergo','POL1022',300000,'2026-10-15','Family','2023-10-15','Siva','9876502022',250000),
(23,23,'ICICI Lombard','POL1023',450000,'2027-04-12','Health','2024-04-12','Kishore','9876502023',400000),
(24,24,'Care Insurance','POL1024',600000,'2028-06-18','Premium','2025-06-18','Prakash','9876502024',550000),
(25,25,'Star Health','POL1025',350000,'2026-09-20','Health','2023-09-20','Deepak','9876502025',300000),
(26,26,'Niva Bupa','POL1026',700000,'2028-08-11','Family','2025-08-11','Arvind','9876502026',650000),
(27,27,'Manipal Cigna','POL1027',400000,'2027-01-14','Health','2024-01-14','Vinoth','9876502027',350000),
(28,28,'HDFC Ergo','POL1028',250000,'2026-03-22','Basic','2023-03-22','Surya','9876502028',200000),
(29,29,'Care Insurance','POL1029',550000,'2028-07-19','Premium','2025-07-19','Hariharan','9876502029',500000),
(30,30,'ICICI Lombard','POL1030',450000,'2027-05-16','Health','2024-05-16','Dharan','9876502030',400000),
(31,31,'Star Health','POL1031',500000,'2027-01-08','Health','2024-01-08','Ramesh','9876502031',450000),
(32,32,'HDFC Ergo','POL1032',300000,'2026-12-25','Family','2023-12-25','Suresh','9876502032',250000),
(33,33,'ICICI Lombard','POL1033',450000,'2027-03-30','Health','2024-03-30','Karthick','9876502033',400000),
(34,34,'Care Insurance','POL1034',650000,'2028-05-27','Premium','2025-05-27','Vignesh','9876502034',600000),
(35,35,'Star Health','POL1035',350000,'2026-07-14','Health','2023-07-14','Prabhu','9876502035',300000),
(36,36,'Niva Bupa','POL1036',700000,'2028-09-01','Family','2025-09-01','Arun','9876502036',650000),
(37,37,'Manipal Cigna','POL1037',400000,'2027-02-09','Health','2024-02-09','Lokesh','9876502037',350000),
(38,38,'HDFC Ergo','POL1038',250000,'2026-04-29','Basic','2023-04-29','Rajesh','9876502038',200000),
(39,39,'Care Insurance','POL1039',550000,'2028-08-13','Premium','2025-08-13','Hari','9876502039',500000),
(40,40,'ICICI Lombard','POL1040',450000,'2027-06-11','Health','2024-06-11','Dinesh','9876502040',400000),
(41,41,'Star Health','POL1041',500000,'2027-01-21','Health','2024-01-21','Ragav','9876502041',450000),
(42,42,'HDFC Ergo','POL1042',300000,'2026-11-09','Family','2023-11-09','Madhan','9876502042',250000),
(43,43,'ICICI Lombard','POL1043',450000,'2027-04-01','Health','2024-04-01','Nithin','9876502043',400000),
(44,44,'Care Insurance','POL1044',600000,'2028-06-15','Premium','2025-06-15','Praveen','9876502044',550000),
(45,45,'Star Health','POL1045',350000,'2026-08-28','Health','2023-08-28','Deepan','9876502045',300000),
(46,46,'Niva Bupa','POL1046',700000,'2028-09-05','Family','2025-09-05','Arul','9876502046',650000),
(47,47,'Manipal Cigna','POL1047',400000,'2027-02-18','Health','2024-02-18','Lokanath','9876502047',350000),
(48,48,'HDFC Ergo','POL1048',250000,'2026-03-31','Basic','2023-03-31','Raja','9876502048',200000),
(49,49,'Care Insurance','POL1049',550000,'2028-07-07','Premium','2025-07-07','Harish','9876502049',500000),
(50,50,'ICICI Lombard','POL1050',450000,'2027-05-24','Health','2024-05-24','Dharshan','9876502050',400000),
(51,51,'Star Health','POL1051',500000,'2027-01-14','Health','2024-01-14','Ramesh Kumar','9876502051',450000),
(52,52,'HDFC Ergo','POL1052',300000,'2026-12-19','Family','2023-12-19','Sathya','9876502052',250000),
(53,53,'ICICI Lombard','POL1053',450000,'2027-03-06','Health','2024-03-06','Kavin','9876502053',400000),
(54,54,'Care Insurance','POL1054',650000,'2028-05-30','Premium','2025-05-30','Vasu Dev','9876502054',600000),
(55,55,'Star Health','POL1055',350000,'2026-07-22','Health','2023-07-22','Ajay','9876502055',300000),
(56,56,'Niva Bupa','POL1056',700000,'2028-08-17','Family','2025-08-17','Saravanan','9876502056',650000),
(57,57,'Manipal Cigna','POL1057',400000,'2027-02-27','Health','2024-02-27','Kumaravel','9876502057',350000),
(58,58,'HDFC Ergo','POL1058',250000,'2026-04-14','Basic','2023-04-14','Balaji','9876502058',200000),
(59,59,'Care Insurance','POL1059',550000,'2028-08-09','Premium','2025-08-09','Sanjay','9876502059',500000),
(60,60,'ICICI Lombard','POL1060',450000,'2027-06-04','Health','2024-06-04','Ravikumar','9876502060',400000),
(61,61,'Star Health','POL1061',500000,'2027-02-02','Health','2024-02-02','Muthukumar','9876502061',450000),
(62,62,'HDFC Ergo','POL1062',300000,'2026-10-27','Family','2023-10-27','Selvam','9876502062',250000),
(63,63,'ICICI Lombard','POL1063',450000,'2027-04-11','Health','2024-04-11','Karthi','9876502063',400000),
(64,64,'Care Insurance','POL1064',600000,'2028-06-08','Premium','2025-06-08','Prithvi','9876502064',550000),
(65,65,'Star Health','POL1065',350000,'2026-09-13','Health','2023-09-13','Dilip','9876502065',300000),
(66,66,'Niva Bupa','POL1066',700000,'2028-08-25','Family','2025-08-25','Arasu','9876502066',650000),
(67,67,'Manipal Cigna','POL1067',400000,'2027-01-17','Health','2024-01-17','Vinay','9876502067',350000),
(68,68,'HDFC Ergo','POL1068',250000,'2026-03-05','Basic','2023-03-05','Suriya','9876502068',200000),
(69,69,'Care Insurance','POL1069',550000,'2028-07-16','Premium','2025-07-16','Harikrishnan','9876502069',500000),
(70,70,'ICICI Lombard','POL1070',450000,'2027-05-28','Health','2024-05-28','Dhanush','9876502070',400000),
(71,71,'Star Health','POL1071',500000,'2027-01-06','Health','2024-01-06','Ragul','9876502071',450000),
(72,72,'HDFC Ergo','POL1072',300000,'2026-12-07','Family','2023-12-07','Mohanraj','9876502072',250000),
(73,73,'ICICI Lombard','POL1073',450000,'2027-03-18','Health','2024-03-18','Naren','9876502073',400000),
(74,74,'Care Insurance','POL1074',650000,'2028-05-21','Premium','2025-05-21','Vimal','9876502074',600000),
(75,75,'Star Health','POL1075',350000,'2026-07-30','Health','2023-07-30','Ajith Kumar','9876502075',300000),
(76,76,'Niva Bupa','POL1076',700000,'2028-09-09','Family','2025-09-09','Sarath','9876502076',650000),
(77,77,'Manipal Cigna','POL1077',400000,'2027-02-23','Health','2024-02-23','Kumaran','9876502077',350000),
(78,78,'HDFC Ergo','POL1078',250000,'2026-04-26','Basic','2023-04-26','Baskar','9876502078',200000),
(79,79,'Care Insurance','POL1079',550000,'2028-08-03','Premium','2025-08-03','Sanjeev','9876502079',500000),
(80,80,'ICICI Lombard','POL1080',450000,'2027-06-09','Health','2024-06-09','Ramesh Babu','9876502080',400000),
(81,81,'Star Health','POL1081',500000,'2027-02-15','Health','2024-02-15','Murugan','9876502081',450000),
(82,82,'HDFC Ergo','POL1082',300000,'2026-11-03','Family','2023-11-03','Selvakumar','9876502082',250000),
(83,83,'ICICI Lombard','POL1083',450000,'2027-04-28','Health','2024-04-28','Kishor','9876502083',400000),
(84,84,'Care Insurance','POL1084',600000,'2028-06-12','Premium','2025-06-12','Pranesh','9876502084',550000),
(85,85,'Star Health','POL1085',350000,'2026-09-01','Health','2023-09-01','Dheena','9876502085',300000),
(86,86,'Niva Bupa','POL1086',700000,'2028-08-20','Family','2025-08-20','Arunkumar','9876502086',650000),
(87,87,'Manipal Cigna','POL1087',400000,'2027-01-26','Health','2024-01-26','Vetrivel','9876502087',350000),
(88,88,'HDFC Ergo','POL1088',250000,'2026-03-10','Basic','2023-03-10','Sundar','9876502088',200000),
(89,89,'Care Insurance','POL1089',550000,'2028-07-25','Premium','2025-07-25','Hariprasad','9876502089',500000),
(90,90,'ICICI Lombard','POL1090',450000,'2027-05-13','Health','2024-05-13','Dharani','9876502090',400000),
(91,91,'Star Health','POL1091',500000,'2027-01-29','Health','2024-01-29','Ragul Raj','9876502091',450000),
(92,92,'HDFC Ergo','POL1092',300000,'2026-12-15','Family','2023-12-15','Muthu','9876502092',250000),
(93,93,'ICICI Lombard','POL1093',450000,'2027-03-09','Health','2024-03-09','Nandha','9876502093',400000),
(94,94,'Care Insurance','POL1094',650000,'2028-05-04','Premium','2025-05-04','Vijay','9876502094',600000),
(95,95,'Star Health','POL1095',350000,'2026-07-11','Health','2023-07-11','Aakash','9876502095',300000),
(96,96,'Niva Bupa','POL1096',700000,'2028-09-14','Family','2025-09-14','Sarvesh','9876502096',650000),
(97,97,'Manipal Cigna','POL1097',400000,'2027-02-05','Health','2024-02-05','Karthikeyan','9876502097',350000),
(98,98,'HDFC Ergo','POL1098',250000,'2026-04-18','Basic','2023-04-18','Balamurugan','9876502098',200000),
(99,99,'Care Insurance','POL1099',550000,'2028-08-27','Premium','2025-08-27','Santhana','9876502099',500000),
(100,100,'ICICI Lombard','POL1100',450000,'2027-06-30','Health','2024-06-30','Ravichandran','9876502100',400000);


select * from Patient_Insurance;

-- Insert room table
INSERT INTO Rooms
(room_type,charge_per_day,status,floor_number,capacity)
VALUES

('General',2000,'Available',1,2),
('ICU',5000,'Occupied',1,1),
('General',2200,'Available',2,2),
('ICU',5500,'Occupied',2,1),
('Deluxe',4000,'Available',3,1),
('General',2100,'Available',1,2),
('ICU',6000,'Occupied',2,1),
('Deluxe',4500,'Available',3,1),
('Isolation',3500,'Occupied',4,1),
('General',2300,'Available',2,2),
('ICU',6200,'Occupied',1,1),
('Deluxe',4700,'Available',3,1),
('General',2400,'Available',2,2),
('Isolation',3600,'Occupied',4,1),
('ICU',5800,'Available',1,1),
('General',2500,'Available',3,2),
('Deluxe',4800,'Occupied',2,1),
('Isolation',3900,'Available',4,1),
('General',2600,'Available',1,2),
('ICU',6500,'Occupied',2,1);

select * from Rooms;

-- Insert Paitent_Admissions
INSERT INTO Patient_Admissions
(patient_id,room_id,admit_date,discharge_date,reason,admission_type,ward_type,initial_condition,discharge_summary,admitted_by)
VALUES

(1,1,'2025-01-10','2025-01-15','Diabetes Treatment','Emergency','General','Stable','Recovered Well','Dr. Kumar'),

(2,2,'2025-01-12','2025-01-18','High BP','Regular','ICU','Critical','BP Stabilized','Dr. Arun'),

(3,3,'2025-01-14','2025-01-17','Asthma Attack','Emergency','General','Critical','Breathing Improved','Dr. Raj'),

(4,4,'2025-01-16','2025-01-20','Migraine','Regular','General','Stable','Condition Improved','Dr. Vimal'),

(5,5,'2025-01-18','2025-01-25','Kidney Stone Surgery','Emergency','ICU','Critical','Surgery Successful','Dr. Prakash'),

(6,6,'2025-01-20','2025-01-24','Arthritis Pain','Regular','General','Stable','Pain Reduced','Dr. Suresh'),

(7,7,'2025-01-21','2025-01-29','Heart Surgery','Emergency','ICU','Critical','Heart Stable','Dr. Karthik'),

(8,8,'2025-01-23','2025-01-26','Viral Fever','Regular','General','Stable','Recovered','Dr. Naveen'),

(9,9,'2025-01-25','2025-02-02','Tuberculosis','Emergency','Isolation','Critical','Under Observation','Dr. Hari'),

(10,10,'2025-01-27','2025-02-05','Cancer Treatment','Regular','ICU','Critical','Chemotherapy Completed','Dr. Ajay'),

(11,11,'2025-02-01','2025-02-05','Diabetes Checkup','Regular','General','Stable','Sugar Controlled','Dr. Kumar'),

(12,12,'2025-02-03','2025-02-08','BP Monitoring','Emergency','ICU','Critical','BP Normal','Dr. Arun'),

(13,13,'2025-02-04','2025-02-07','Asthma Problem','Regular','General','Stable','Breathing Normal','Dr. Raj'),

(14,14,'2025-02-06','2025-02-09','Migraine Issue','Regular','General','Stable','Headache Reduced','Dr. Vimal'),

(15,15,'2025-02-08','2025-02-14','Kidney Stone','Emergency','ICU','Critical','Stone Removed','Dr. Prakash'),

(16,16,'2025-02-10','2025-02-13','Joint Pain','Regular','General','Stable','Improved','Dr. Suresh'),

(17,17,'2025-02-12','2025-02-20','Heart Disease','Emergency','ICU','Critical','Condition Stable','Dr. Karthik'),

(18,18,'2025-02-14','2025-02-16','Fever','Regular','General','Stable','Recovered','Dr. Naveen'),

(19,19,'2025-02-16','2025-02-25','TB Treatment','Emergency','Isolation','Critical','Medication Continued','Dr. Hari'),

(20,20,'2025-02-18','2025-02-28','Cancer Surgery','Regular','ICU','Critical','Recovery Good','Dr. Ajay'),

(21,1,'2025-03-01','2025-03-05','Diabetes Care','Regular','General','Stable','Recovered Well','Dr. Kumar'),

(22,2,'2025-03-02','2025-03-07','Hypertension','Emergency','ICU','Critical','BP Controlled','Dr. Arun'),

(23,3,'2025-03-03','2025-03-06','Asthma Treatment','Regular','General','Stable','Breathing Improved','Dr. Raj'),

(24,4,'2025-03-04','2025-03-08','Migraine','Regular','General','Stable','Condition Better','Dr. Vimal'),

(25,5,'2025-03-05','2025-03-11','Kidney Stone','Emergency','ICU','Critical','Surgery Successful','Dr. Prakash'),

(26,6,'2025-03-06','2025-03-10','Arthritis','Regular','General','Stable','Pain Reduced','Dr. Suresh'),

(27,7,'2025-03-07','2025-03-15','Heart Checkup','Emergency','ICU','Critical','Heart Stable','Dr. Karthik'),

(28,8,'2025-03-08','2025-03-10','Fever','Regular','General','Stable','Recovered','Dr. Naveen'),

(29,9,'2025-03-09','2025-03-18','Tuberculosis','Emergency','Isolation','Critical','Medication Given','Dr. Hari'),

(30,10,'2025-03-10','2025-03-20','Cancer Therapy','Regular','ICU','Critical','Treatment Completed','Dr. Ajay'),

(31,1,'2025-03-11','2025-03-14','Diabetes Monitoring','Regular','General','Stable','Sugar Level Normal','Dr. Kumar'),

(32,2,'2025-03-12','2025-03-16','BP Problem','Emergency','ICU','Critical','Condition Stable','Dr. Arun'),

(33,3,'2025-03-13','2025-03-15','Asthma Issue','Regular','General','Stable','Recovered','Dr. Raj'),

(34,4,'2025-03-14','2025-03-18','Migraine Attack','Regular','General','Stable','Headache Reduced','Dr. Vimal'),

(35,5,'2025-03-15','2025-03-22','Kidney Surgery','Emergency','ICU','Critical','Recovery Good','Dr. Prakash'),

(36,6,'2025-03-16','2025-03-19','Arthritis Pain','Regular','General','Stable','Improved','Dr. Suresh'),

(37,7,'2025-03-17','2025-03-25','Heart Surgery','Emergency','ICU','Critical','Heart Function Normal','Dr. Karthik'),

(38,8,'2025-03-18','2025-03-20','Seasonal Fever','Regular','General','Stable','Recovered','Dr. Naveen'),

(39,9,'2025-03-19','2025-03-28','TB Infection','Emergency','Isolation','Critical','Observation Continued','Dr. Hari'),

(40,10,'2025-03-20','2025-03-30','Cancer Care','Regular','ICU','Critical','Treatment Successful','Dr. Ajay'),

(41,1,'2025-04-01','2025-04-04','Diabetes','Regular','General','Stable','Recovered','Dr. Kumar'),

(42,2,'2025-04-02','2025-04-08','BP Check','Emergency','ICU','Critical','BP Stabilized','Dr. Arun'),

(43,3,'2025-04-03','2025-04-06','Asthma','Regular','General','Stable','Improved','Dr. Raj'),

(44,4,'2025-04-04','2025-04-09','Migraine','Regular','General','Stable','Headache Reduced','Dr. Vimal'),

(45,5,'2025-04-05','2025-04-12','Kidney Stone','Emergency','ICU','Critical','Stone Removed','Dr. Prakash'),

(46,6,'2025-04-06','2025-04-09','Arthritis','Regular','General','Stable','Pain Reduced','Dr. Suresh'),

(47,7,'2025-04-07','2025-04-15','Heart Disease','Emergency','ICU','Critical','Condition Better','Dr. Karthik'),

(48,8,'2025-04-08','2025-04-10','Fever','Regular','General','Stable','Recovered','Dr. Naveen'),

(49,9,'2025-04-09','2025-04-18','TB','Emergency','Isolation','Critical','Medication Ongoing','Dr. Hari'),

(50,10,'2025-04-10','2025-04-19','Cancer','Regular','ICU','Critical','Recovery Good','Dr. Ajay'),

(51,1,'2025-04-11','2025-04-15','Diabetes Care','Regular','General','Stable','Normal','Dr. Kumar'),

(52,2,'2025-04-12','2025-04-17','Hypertension','Emergency','ICU','Critical','BP Controlled','Dr. Arun'),

(53,3,'2025-04-13','2025-04-16','Asthma Attack','Regular','General','Stable','Improved','Dr. Raj'),

(54,4,'2025-04-14','2025-04-18','Migraine','Regular','General','Stable','Recovered','Dr. Vimal'),

(55,5,'2025-04-15','2025-04-22','Kidney Surgery','Emergency','ICU','Critical','Successful Surgery','Dr. Prakash'),

(56,6,'2025-04-16','2025-04-19','Joint Pain','Regular','General','Stable','Condition Better','Dr. Suresh'),

(57,7,'2025-04-17','2025-04-26','Heart Surgery','Emergency','ICU','Critical','Heart Stable','Dr. Karthik'),

(58,8,'2025-04-18','2025-04-20','Fever','Regular','General','Stable','Recovered','Dr. Naveen'),

(59,9,'2025-04-19','2025-04-28','Tuberculosis','Emergency','Isolation','Critical','Observation Continued','Dr. Hari'),

(60,10,'2025-04-20','2025-04-30','Cancer Treatment','Regular','ICU','Critical','Treatment Finished','Dr. Ajay'),

(61,1,'2025-05-01','2025-05-05','Diabetes','Regular','General','Stable','Recovered','Dr. Kumar'),

(62,2,'2025-05-02','2025-05-07','BP Issue','Emergency','ICU','Critical','BP Stable','Dr. Arun'),

(63,3,'2025-05-03','2025-05-06','Asthma','Regular','General','Stable','Improved','Dr. Raj'),

(64,4,'2025-05-04','2025-05-08','Migraine','Regular','General','Stable','Reduced Symptoms','Dr. Vimal'),

(65,5,'2025-05-05','2025-05-11','Kidney Stone','Emergency','ICU','Critical','Recovered','Dr. Prakash'),

(66,6,'2025-05-06','2025-05-09','Arthritis','Regular','General','Stable','Pain Reduced','Dr. Suresh'),

(67,7,'2025-05-07','2025-05-15','Heart Disease','Emergency','ICU','Critical','Stable','Dr. Karthik'),

(68,8,'2025-05-08','2025-05-10','Viral Fever','Regular','General','Stable','Recovered','Dr. Naveen'),

(69,9,'2025-05-09','2025-05-18','TB Treatment','Emergency','Isolation','Critical','Medication Continued','Dr. Hari'),

(70,10,'2025-05-10','2025-05-20','Cancer Therapy','Regular','ICU','Critical','Treatment Completed','Dr. Ajay'),

(71,1,'2025-05-11','2025-05-14','Diabetes Monitoring','Regular','General','Stable','Normal','Dr. Kumar'),

(72,2,'2025-05-12','2025-05-17','Hypertension','Emergency','ICU','Critical','Condition Stable','Dr. Arun'),

(73,3,'2025-05-13','2025-05-15','Asthma Care','Regular','General','Stable','Recovered','Dr. Raj'),

(74,4,'2025-05-14','2025-05-18','Migraine','Regular','General','Stable','Headache Reduced','Dr. Vimal'),

(75,5,'2025-05-15','2025-05-22','Kidney Surgery','Emergency','ICU','Critical','Recovery Good','Dr. Prakash'),

(76,6,'2025-05-16','2025-05-19','Arthritis','Regular','General','Stable','Improved','Dr. Suresh'),

(77,7,'2025-05-17','2025-05-25','Heart Surgery','Emergency','ICU','Critical','Heart Stable','Dr. Karthik'),

(78,8,'2025-05-18','2025-05-20','Seasonal Fever','Regular','General','Stable','Recovered','Dr. Naveen'),

(79,9,'2025-05-19','2025-05-28','TB Infection','Emergency','Isolation','Critical','Observation Continued','Dr. Hari'),

(80,10,'2025-05-20','2025-05-30','Cancer Care','Regular','ICU','Critical','Treatment Successful','Dr. Ajay');

select * from Patient_Admissions;

INSERT INTO Emergency_Contacts
(patient_id,name,relation,phone,alternate_phone,address,email)
VALUES

(1,'Ramesh','Father','9876503001','9876504001','Chennai','ramesh1@gmail.com'),

(2,'Lakshmi','Mother','9876503002',NULL,'Coimbatore','lakshmi2@gmail.com'),

(3,'Suresh','Brother','9876503003','9876504003','Madurai','suresh3@gmail.com'),

(4,'Priya','Sister','9876503004',NULL,'Salem','priya4@gmail.com'),

(5,'Kumar','Father','9876503005','9876504005','Trichy','kumar5@gmail.com'),

(6,'Meena','Mother','9876503006',NULL,'Erode','meena6@gmail.com'),

(7,'Arun','Brother','9876503007','9876504007','Vellore','arun7@gmail.com'),

(8,'Divya','Wife','9876503008',NULL,'Chennai','divya8@gmail.com'),

(9,'Prakash','Father','9876503009','9876504009','Madurai','prakash9@gmail.com'),

(10,'Nisha','Mother','9876503010',NULL,'Salem','nisha10@gmail.com'),

(11,'Karthik','Brother','9876503011','9876504011','Trichy','karthik11@gmail.com'),

(12,'Anitha','Sister','9876503012',NULL,'Coimbatore','anitha12@gmail.com'),

(13,'Saravanan','Father','9876503013','9876504013','Erode','saravanan13@gmail.com'),

(14,'Revathi','Mother','9876503014',NULL,'Chennai','revathi14@gmail.com'),

(15,'Mohan','Brother','9876503015','9876504015','Madurai','mohan15@gmail.com'),

(16,'Deepa','Wife','9876503016',NULL,'Vellore','deepa16@gmail.com'),

(17,'Rajesh','Father','9876503017','9876504017','Salem','rajesh17@gmail.com'),

(18,'Kavitha','Mother','9876503018',NULL,'Trichy','kavitha18@gmail.com'),

(19,'Hari','Brother','9876503019','9876504019','Erode','hari19@gmail.com'),

(20,'Swathi','Sister','9876503020',NULL,'Chennai','swathi20@gmail.com'),

(21,'Vignesh','Father','9876503021','9876504021','Madurai','vignesh21@gmail.com'),

(22,'Latha','Mother','9876503022',NULL,'Salem','latha22@gmail.com'),

(23,'Prabhu','Brother','9876503023','9876504023','Coimbatore','prabhu23@gmail.com'),

(24,'Keerthana','Wife','9876503024',NULL,'Vellore','keerthana24@gmail.com'),

(25,'Sathish','Father','9876503025','9876504025','Erode','sathish25@gmail.com'),

(26,'Geetha','Mother','9876503026',NULL,'Trichy','geetha26@gmail.com'),

(27,'Lokesh','Brother','9876503027','9876504027','Madurai','lokesh27@gmail.com'),

(28,'Aarthi','Sister','9876503028',NULL,'Salem','aarthi28@gmail.com'),

(29,'Dinesh','Father','9876503029','9876504029','Chennai','dinesh29@gmail.com'),

(30,'Preethi','Mother','9876503030',NULL,'Coimbatore','preethi30@gmail.com'),

(31,'Ajith','Brother','9876503031','9876504031','Vellore','ajith31@gmail.com'),

(32,'Harini','Wife','9876503032',NULL,'Erode','harini32@gmail.com'),

(33,'Ravi','Father','9876503033','9876504033','Madurai','ravi33@gmail.com'),

(34,'Nandhini','Mother','9876503034',NULL,'Trichy','nandhini34@gmail.com'),

(35,'Kishore','Brother','9876503035','9876504035','Salem','kishore35@gmail.com'),

(36,'Pooja','Sister','9876503036',NULL,'Chennai','pooja36@gmail.com'),

(37,'Aravind','Father','9876503037','9876504037','Coimbatore','aravind37@gmail.com'),

(38,'Megha','Mother','9876503038',NULL,'Vellore','megha38@gmail.com'),

(39,'Bala','Brother','9876503039','9876504039','Erode','bala39@gmail.com'),

(40,'Sneha','Wife','9876503040',NULL,'Madurai','sneha40@gmail.com'),

(41,'Muthu','Father','9876503041','9876504041','Salem','muthu41@gmail.com'),

(42,'Shalini','Mother','9876503042',NULL,'Chennai','shalini42@gmail.com'),

(43,'Vinoth','Brother','9876503043','9876504043','Trichy','vinoth43@gmail.com'),

(44,'Ramya','Sister','9876503044',NULL,'Coimbatore','ramya44@gmail.com'),

(45,'Kannan','Father','9876503045','9876504045','Vellore','kannan45@gmail.com'),

(46,'Anu','Mother','9876503046',NULL,'Madurai','anu46@gmail.com'),

(47,'Siva','Brother','9876503047','9876504047','Erode','siva47@gmail.com'),

(48,'Monika','Wife','9876503048',NULL,'Salem','monika48@gmail.com'),

(49,'Vasu','Father','9876503049','9876504049','Chennai','vasu49@gmail.com'),

(50,'Raji','Mother','9876503050',NULL,'Coimbatore','raji50@gmail.com'),

(51,'Kumaravel','Brother','9876503051','9876504051','Trichy','kumaravel51@gmail.com'),

(52,'Pavithra','Sister','9876503052',NULL,'Vellore','pavithra52@gmail.com'),

(53,'Praveen','Father','9876503053','9876504053','Madurai','praveen53@gmail.com'),

(54,'Divya','Mother','9876503054',NULL,'Erode','divya54@gmail.com'),

(55,'Gokul','Brother','9876503055','9876504055','Salem','gokul55@gmail.com'),

(56,'Nivetha','Wife','9876503056',NULL,'Chennai','nivetha56@gmail.com'),

(57,'Harish','Father','9876503057','9876504057','Coimbatore','harish57@gmail.com'),

(58,'Mahalakshmi','Mother','9876503058',NULL,'Trichy','mahalakshmi58@gmail.com'),

(59,'Karthi','Brother','9876503059','9876504059','Vellore','karthi59@gmail.com'),

(60,'Janani','Sister','9876503060',NULL,'Madurai','janani60@gmail.com'),

(61,'Dharan','Father','9876503061','9876504061','Salem','dharan61@gmail.com'),

(62,'Meera','Mother','9876503062',NULL,'Erode','meera62@gmail.com'),

(63,'Ashok','Brother','9876503063','9876504063','Chennai','ashok63@gmail.com'),

(64,'Sanjana','Wife','9876503064',NULL,'Coimbatore','sanjana64@gmail.com'),

(65,'Naveen','Father','9876503065','9876504065','Trichy','naveen65@gmail.com'),

(66,'Bhavani','Mother','9876503066',NULL,'Vellore','bhavani66@gmail.com'),

(67,'Manoj','Brother','9876503067','9876504067','Madurai','manoj67@gmail.com'),

(68,'Keerthi','Sister','9876503068',NULL,'Salem','keerthi68@gmail.com'),

(69,'Sundar','Father','9876503069','9876504069','Chennai','sundar69@gmail.com'),

(70,'Aishwarya','Mother','9876503070',NULL,'Erode','aishwarya70@gmail.com'),

(71,'Raghavan','Father','9876503071','9876504071','Trichy','raghavan71@gmail.com'),
(72,'Kavya','Mother','9876503072',NULL,'Chennai','kavya72@gmail.com'),
(73,'Vijay','Brother','9876503073','9876504073','Coimbatore','vijay73@gmail.com'),
(74,'Anjali','Sister','9876503074',NULL,'Madurai','anjali74@gmail.com'),
(75,'Murugan','Father','9876503075','9876504075','Salem','murugan75@gmail.com'),
(76,'Revina','Mother','9876503076',NULL,'Erode','revina76@gmail.com'),
(77,'Kiran','Brother','9876503077','9876504077','Vellore','kiran77@gmail.com'),
(78,'Pavani','Wife','9876503078',NULL,'Trichy','pavani78@gmail.com'),
(79,'Selvam','Father','9876503079','9876504079','Chennai','selvam79@gmail.com'),
(80,'Rithika','Mother','9876503080',NULL,'Coimbatore','rithika80@gmail.com'),

(81,'Pradeep','Brother','9876503081','9876504081','Madurai','pradeep81@gmail.com'),
(82,'Harini','Sister','9876503082',NULL,'Salem','harini82@gmail.com'),
(83,'Magesh','Father','9876503083','9876504083','Erode','magesh83@gmail.com'),
(84,'Nivetha','Mother','9876503084',NULL,'Vellore','nivetha84@gmail.com'),
(85,'Sanjay','Brother','9876503085','9876504085','Trichy','sanjay85@gmail.com'),
(86,'Pooja','Wife','9876503086',NULL,'Chennai','pooja86@gmail.com'),
(87,'Dharun','Father','9876503087','9876504087','Coimbatore','dharun87@gmail.com'),
(88,'Swetha','Mother','9876503088',NULL,'Madurai','swetha88@gmail.com'),
(89,'Hariharan','Brother','9876503089','9876504089','Salem','hariharan89@gmail.com'),
(90,'Ramya','Sister','9876503090',NULL,'Erode','ramya90@gmail.com'),

(91,'Vimal','Father','9876503091','9876504091','Vellore','vimal91@gmail.com'),
(92,'Deepika','Mother','9876503092',NULL,'Trichy','deepika92@gmail.com'),
(93,'Ashwin','Brother','9876503093','9876504093','Chennai','ashwin93@gmail.com'),
(94,'Monisha','Wife','9876503094',NULL,'Coimbatore','monisha94@gmail.com'),
(95,'Ganesan','Father','9876503095','9876504095','Madurai','ganesan95@gmail.com'),
(96,'Ranjani','Mother','9876503096',NULL,'Salem','ranjani96@gmail.com'),
(97,'Karthick','Brother','9876503097','9876504097','Erode','karthick97@gmail.com'),
(98,'Janani','Sister','9876503098',NULL,'Vellore','janani98@gmail.com'),
(99,'Arun Kumar','Father','9876503099','9876504099','Trichy','arunkumar99@gmail.com'),
(100,'Megha','Mother','9876503100',NULL,'Chennai','megha100@gmail.com'),

(101,'Rohit','Brother','9876503101','9876504101','Coimbatore','rohit101@gmail.com'),
(102,'Sowmiya','Wife','9876503102',NULL,'Madurai','sowmiya102@gmail.com'),
(103,'Balaji','Father','9876503103','9876504103','Salem','balaji103@gmail.com'),
(104,'Kirthana','Mother','9876503104',NULL,'Erode','kirthana104@gmail.com'),
(105,'Dinesh','Brother','9876503105','9876504105','Vellore','dinesh105@gmail.com'),
(106,'Anu Priya','Sister','9876503106',NULL,'Trichy','anu106@gmail.com'),
(107,'Mohanraj','Father','9876503107','9876504107','Chennai','mohanraj107@gmail.com'),
(108,'Nisha','Mother','9876503108',NULL,'Coimbatore','nisha108@gmail.com'),
(109,'Lokesh','Brother','9876503109','9876504109','Madurai','lokesh109@gmail.com'),
(110,'Shruthi','Wife','9876503110',NULL,'Salem','shruthi110@gmail.com'),

(111,'Rajkumar','Father','9876503111','9876504111','Erode','rajkumar111@gmail.com'),
(112,'Bhavana','Mother','9876503112',NULL,'Vellore','bhavana112@gmail.com'),
(113,'Vignesh','Brother','9876503113','9876504113','Trichy','vignesh113@gmail.com'),
(114,'Keerthana','Sister','9876503114',NULL,'Chennai','keerthana114@gmail.com'),
(115,'Sathish','Father','9876503115','9876504115','Coimbatore','sathish115@gmail.com'),
(116,'Aarthi','Mother','9876503116',NULL,'Madurai','aarthi116@gmail.com'),
(117,'Pravin','Brother','9876503117','9876504117','Salem','pravin117@gmail.com'),
(118,'Divakar','Wife','9876503118',NULL,'Erode','divakar118@gmail.com'),
(119,'Kannan','Father','9876503119','9876504119','Vellore','kannan119@gmail.com'),
(120,'Madhumitha','Mother','9876503120',NULL,'Trichy','madhumitha120@gmail.com'),

(121,'Vinay','Brother','9876503121','9876504121','Chennai','vinay121@gmail.com'),
(122,'Haritha','Sister','9876503122',NULL,'Coimbatore','haritha122@gmail.com'),
(123,'Ramesh Kumar','Father','9876503123','9876504123','Madurai','rameshkumar123@gmail.com'),
(124,'Anitha','Mother','9876503124',NULL,'Salem','anitha124@gmail.com'),
(125,'Sriram','Brother','9876503125','9876504125','Erode','sriram125@gmail.com'),
(126,'Pavithra','Wife','9876503126',NULL,'Vellore','pavithra126@gmail.com'),
(127,'Aravind','Father','9876503127','9876504127','Trichy','aravind127@gmail.com'),
(128,'Nandhini','Mother','9876503128',NULL,'Chennai','nandhini128@gmail.com'),
(129,'Harish','Brother','9876503129','9876504129','Coimbatore','harish129@gmail.com'),
(130,'Rashmika','Sister','9876503130',NULL,'Madurai','rashmika130@gmail.com'),

(131,'Manikandan','Father','9876503131','9876504131','Salem','manikandan131@gmail.com'),
(132,'Lalitha','Mother','9876503132',NULL,'Erode','lalitha132@gmail.com'),
(133,'Naveen Raj','Brother','9876503133','9876504133','Vellore','naveen133@gmail.com'),
(134,'Sangeetha','Wife','9876503134',NULL,'Trichy','sangeetha134@gmail.com'),
(135,'Bharath','Father','9876503135','9876504135','Chennai','bharath135@gmail.com'),
(136,'Kokila','Mother','9876503136',NULL,'Coimbatore','kokila136@gmail.com'),
(137,'Ajith','Brother','9876503137','9876504137','Madurai','ajith137@gmail.com'),
(138,'Meenakshi','Sister','9876503138',NULL,'Salem','meenakshi138@gmail.com'),
(139,'Surya','Father','9876503139','9876504139','Erode','surya139@gmail.com'),
(140,'Prema','Mother','9876503140',NULL,'Vellore','prema140@gmail.com'),

(141,'Kishore','Brother','9876503141','9876504141','Trichy','kishore141@gmail.com'),
(142,'Lavanya','Wife','9876503142',NULL,'Chennai','lavanya142@gmail.com'),
(143,'Ravi','Father','9876503143','9876504143','Coimbatore','ravi143@gmail.com'),
(144,'Jeevitha','Mother','9876503144',NULL,'Madurai','jeevitha144@gmail.com'),
(145,'Dharshan','Brother','9876503145','9876504145','Salem','dharshan145@gmail.com'),
(146,'Kaviya','Sister','9876503146',NULL,'Erode','kaviya146@gmail.com'),
(147,'Saravanan','Father','9876503147','9876504147','Vellore','saravanan147@gmail.com'),
(148,'Rithanya','Mother','9876503148',NULL,'Trichy','rithanya148@gmail.com'),
(149,'Prakash','Brother','9876503149','9876504149','Chennai','prakash149@gmail.com'),
(150,'Aishwarya','Wife','9876503150',NULL,'Coimbatore','aishwarya150@gmail.com');

select * from Emergency_Contacts;

SELECT COUNT(*) FROM Emergency_Contacts;

INSERT INTO Departments
(department_name,description,head_of_department,contact_number,location)
VALUES
('Cardiology','Heart related treatments and surgeries',NULL,'044-4001001','Block A'),
('Neurology','Brain and nervous system treatment',NULL,'044-4001002','Block B'),
('Pulmonology','Lung and respiratory care',NULL,'044-4001003','Block C'),
('General Medicine','General health consultation',NULL,'044-4001004','Block D'),
('Urology','Kidney and urinary treatment',NULL,'044-4001005','Block E'),
('Orthopedics','Bone and joint treatments',NULL,'044-4001006','Block F'),
('Oncology','Cancer diagnosis and treatment',NULL,'044-4001007','Block G'),
('Dermatology','Skin related treatments',NULL,'044-4001008','Block H'),
('ENT','Ear nose throat treatments',NULL,'044-4001009','Block I'),
('Pediatrics','Child healthcare department',NULL,'044-4001010','Block J'),
('Gynecology','Women health treatments',NULL,'044-4001011','Block K'),
('Nephrology','Kidney specialist department',NULL,'044-4001012','Block L'),
('Psychiatry','Mental health treatments',NULL,'044-4001013','Block M'),
('Radiology','Scanning and imaging services',NULL,'044-4001014','Block N'),
('Anesthesiology','Anesthesia and pain management',NULL,'044-4001015','Block O'),
('Dentistry','Dental treatments and surgery',NULL,'044-4001016','Block P'),
('Ophthalmology','Eye care and surgeries',NULL,'044-4001017','Block Q');

select * from Departments;

INSERT INTO Doctors
(name,specialization,phone,experience,department_id,email,qualification,joining_date,consultation_fee,status,profile_photo,Availability_status)
VALUES

('Dr. Kumar','Cardiologist','9876510001',12,1,'kumar@hospital.com','MBBS MD','2018-01-10',800,'Active','kumar.jpg','Available'),

('Dr. Arun','Neurologist','9876510002',10,2,'arun@hospital.com','MBBS MD','2019-03-15',900,'Active','arun.jpg','Available'),

('Dr. Raj','Pulmonologist','9876510003',8,3,'raj@hospital.com','MBBS MD','2020-05-12',700,'Active','raj.jpg','Available'),

('Dr. Vimal','General Physician','9876510004',6,4,'vimal@hospital.com','MBBS','2021-02-18',500,'Active','vimal.jpg','Available'),

('Dr. Prakash','Urologist','9876510005',15,5,'prakash@hospital.com','MBBS MS','2017-08-20',1000,'Active','prakash.jpg','Available'),

('Dr. Suresh','Orthopedic','9876510006',9,6,'suresh@hospital.com','MBBS MS','2019-09-11',850,'Active','suresh.jpg','Available'),

('Dr. Karthik','Cardiac Surgeon','9876510007',14,1,'karthik@hospital.com','MBBS MCh','2016-07-01',1500,'Active','karthik.jpg','Available'),

('Dr. Naveen','General Physician','9876510008',5,4,'naveen@hospital.com','MBBS','2022-01-25',450,'Active','naveen.jpg','Available'),

('Dr. Hari','Pulmonologist','9876510009',11,3,'hari@hospital.com','MBBS MD','2018-11-30',750,'Active','hari.jpg','Available'),

('Dr. Ajay','Oncologist','9876510010',13,7,'ajay@hospital.com','MBBS DM','2017-06-10',1200,'Active','ajay.jpg','Available'),

('Dr. Meena','Dermatologist','9876510011',7,8,'meena@hospital.com','MBBS DDVL','2020-04-05',650,'Active','meena.jpg','Available'),

('Dr. Divya','ENT Specialist','9876510012',9,9,'divya@hospital.com','MBBS MS','2019-12-12',700,'Active','divya.jpg','Available'),

('Dr. Lokesh','Pediatrician','9876510013',8,10,'lokesh@hospital.com','MBBS MD','2020-06-22',600,'Active','lokesh.jpg','Available'),

('Dr. Priya','Gynecologist','9876510014',10,11,'priya@hospital.com','MBBS MS','2018-03-14',950,'Active','priya.jpg','Available'),

('Dr. Santhosh','Nephrologist','9876510015',12,12,'santhosh@hospital.com','MBBS DM','2017-09-09',1100,'Active','santhosh.jpg','Available'),

('Dr. Deepak','Psychiatrist','9876510016',6,13,'deepak@hospital.com','MBBS MD','2021-01-19',700,'Active','deepak.jpg','Available'),

('Dr. Swetha','Radiologist','9876510017',11,14,'swetha@hospital.com','MBBS MD','2018-08-08',900,'Active','swetha.jpg','Available'),

('Dr. Mohan','Anesthesiologist','9876510018',13,15,'mohan@hospital.com','MBBS DA','2017-02-02',950,'Active','mohan.jpg','Available'),

('Dr. Keerthi','Dentist','9876510019',5,16,'keerthi@hospital.com','BDS','2022-05-05',500,'Active','keerthi.jpg','Available'),

('Dr. Bharath','Ophthalmologist','9876510020',9,17,'bharath@hospital.com','MBBS MS','2019-07-17',800,'Active','bharath.jpg','Available'),

('Dr. Ravi','Cardiologist','9876510021',14,1,'ravi@hospital.com','MBBS MD','2016-09-21',850,'Active','ravi.jpg','Available'),

('Dr. Nisha','Neurologist','9876510022',8,2,'nisha@hospital.com','MBBS MD','2020-10-01',900,'Active','nisha.jpg','Available'),

('Dr. Arvind','Orthopedic','9876510023',10,6,'arvind@hospital.com','MBBS MS','2019-01-15',850,'Active','arvind.jpg','Available'),

('Dr. Kavya','Dermatologist','9876510024',7,8,'kavya@hospital.com','MBBS DDVL','2021-04-09',650,'Active','kavya.jpg','Available'),

('Dr. Manoj','ENT Specialist','9876510025',6,9,'manoj@hospital.com','MBBS MS','2021-11-11',700,'Active','manoj.jpg','Available'),

('Dr. Ramesh','Pediatrician','9876510026',9,10,'ramesh@hospital.com','MBBS MD','2019-05-23',600,'Active','ramesh.jpg','Available'),

('Dr. Anu','Gynecologist','9876510027',12,11,'anu@hospital.com','MBBS MS','2017-08-14',1000,'Active','anu.jpg','Available'),

('Dr. Gokul','Nephrologist','9876510028',11,12,'gokul@hospital.com','MBBS DM','2018-12-19',1150,'Active','gokul.jpg','Available'),

('Dr. Sneha','Psychiatrist','9876510029',5,13,'sneha@hospital.com','MBBS MD','2022-03-08',750,'Active','sneha.jpg','Available'),

('Dr. Vinoth','Radiologist','9876510030',10,14,'vinoth@hospital.com','MBBS MD','2019-06-30',950,'Active','vinoth.jpg','Available');

SELECT COUNT(*) FROM Doctors;
select * from Doctors;

Update Doctors
set Availability_status="Not Available"
where doctor_id between 7 and 13;

select * from Doctors;


INSERT INTO Doctor_Schedule
(doctor_id,available_day,start_time,end_time,shift_type,max_patients_per_day,break_time)
VALUES
(1,'Monday','09:00:00','17:00:00','Morning',25,'13:00:00'),
(2,'Tuesday','10:00:00','18:00:00','Morning',20,'14:00:00'),
(3,'Wednesday','08:00:00','16:00:00','Morning',22,'12:30:00'),
(4,'Thursday','09:30:00','17:30:00','Morning',30,'13:30:00'),
(5,'Friday','10:00:00','19:00:00','Evening',18,'15:00:00'),
(6,'Saturday','08:30:00','15:30:00','Morning',24,'12:00:00'),
(7,'Monday','11:00:00','20:00:00','Evening',15,'16:00:00'),
(8,'Tuesday','09:00:00','17:00:00','Morning',28,'13:00:00'),
(9,'Wednesday','10:30:00','18:30:00','Evening',20,'14:30:00'),
(10,'Thursday','08:00:00','16:00:00','Morning',16,'12:30:00'),
(11,'Friday','09:00:00','17:00:00','Morning',25,'13:00:00'),
(12,'Saturday','10:00:00','18:00:00','Evening',19,'14:00:00'),
(13,'Monday','08:30:00','16:30:00','Morning',21,'12:30:00'),
(14,'Tuesday','09:30:00','17:30:00','Morning',23,'13:30:00'),
(15,'Wednesday','10:00:00','19:00:00','Evening',17,'15:00:00'),
(16,'Thursday','08:00:00','15:00:00','Morning',26,'12:00:00'),
(17,'Friday','11:00:00','20:00:00','Evening',14,'16:00:00'),
(18,'Saturday','09:00:00','17:00:00','Morning',27,'13:00:00'),
(19,'Monday','10:30:00','18:30:00','Evening',20,'14:30:00'),
(20,'Tuesday','08:00:00','16:00:00','Morning',18,'12:30:00'),
(21,'Wednesday','09:00:00','17:00:00','Morning',24,'13:00:00'),
(22,'Thursday','10:00:00','18:00:00','Evening',22,'14:00:00'),
(23,'Friday','08:30:00','16:30:00','Morning',23,'12:30:00'),
(24,'Saturday','09:30:00','17:30:00','Morning',25,'13:30:00'),
(25,'Monday','10:00:00','19:00:00','Evening',16,'15:00:00'),
(26,'Tuesday','08:00:00','15:00:00','Morning',28,'12:00:00'),
(27,'Wednesday','11:00:00','20:00:00','Evening',15,'16:00:00'),
(28,'Thursday','09:00:00','17:00:00','Morning',26,'13:00:00'),
(29,'Friday','10:30:00','18:30:00','Evening',19,'14:30:00'),
(30,'Saturday','08:00:00','16:00:00','Morning',20,'12:30:00');



select * from  Doctor_Schedule;

SELECT doctor_id,name FROM Doctors;
SELECT COUNT(*) FROM Doctors;
TRUNCATE TABLE Doctor_Schedule;
TRUNCATE TABLE Doctors;
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE Doctors;
SET FOREIGN_KEY_CHECKS = 1;
SELECT doctor_id,name FROM Doctors;

INSERT INTO Staff (name, role, phone, salary, department_id, email, joining_date, shift, address, status) VALUES
('Ravi', 'Manager', '9000000001', 50000, 1, 'ravi1@gmail.com', '2023-01-01', 'Morning', 'Chennai', 'Active'),
('Priya', 'Nurse', '9000000002', 25000, 2, 'priya2@gmail.com', '2023-01-02', 'Night', 'Chennai', 'Active'),
('Arun', 'Doctor', '9000000003', 80000, 3, 'arun3@gmail.com', '2023-01-03', 'Morning', 'Madurai', 'Active'),
('Divya', 'Receptionist', '9000000004', 20000, 1, 'divya4@gmail.com', '2023-01-04', 'Evening', 'Trichy', 'Active'),
('Karthik', 'Technician', '9000000005', 30000, 2, 'karthik5@gmail.com', '2023-01-05', 'Night', 'Salem', 'Inactive'),

('Meena', 'Nurse', '9000000006', 26000, 2, 'meena6@gmail.com', '2023-01-06', 'Morning', 'Chennai', 'Active'),
('Suresh', 'Doctor', '9000000007', 85000, 3, 'suresh7@gmail.com', '2023-01-07', 'Evening', 'Madurai', 'Active'),
('Anitha', 'Receptionist', '9000000008', 21000, 1, 'anitha8@gmail.com', '2023-01-08', 'Night', 'Trichy', 'Active'),
('Vijay', 'Manager', '9000000009', 52000, 1, 'vijay9@gmail.com', '2023-01-09', 'Morning', 'Chennai', 'Active'),
('Latha', 'Technician', '9000000010', 31000, 2, 'latha10@gmail.com', '2023-01-10', 'Evening', 'Salem', 'Inactive'),

('Raj', 'Doctor', '9000000011', 78000, 3, 'raj11@gmail.com', '2023-01-11', 'Night', 'Madurai', 'Active'),
('Kavya', 'Nurse', '9000000012', 27000, 2, 'kavya12@gmail.com', '2023-01-12', 'Morning', 'Chennai', 'Active'),
('Manoj', 'Technician', '9000000013', 32000, 2, 'manoj13@gmail.com', '2023-01-13', 'Evening', 'Trichy', 'Active'),
('Sneha', 'Receptionist', '9000000014', 22000, 1, 'sneha14@gmail.com', '2023-01-14', 'Night', 'Salem', 'Inactive'),
('Ajith', 'Manager', '9000000015', 54000, 1, 'ajith15@gmail.com', '2023-01-15', 'Morning', 'Chennai', 'Active'),

('Deepa', 'Nurse', '9000000016', 25500, 2, 'deepa16@gmail.com', '2023-01-16', 'Evening', 'Madurai', 'Active'),
('Hari', 'Doctor', '9000000017', 90000, 3, 'hari17@gmail.com', '2023-01-17', 'Night', 'Trichy', 'Active'),
('Nisha', 'Receptionist', '9000000018', 23000, 1, 'nisha18@gmail.com', '2023-01-18', 'Morning', 'Salem', 'Active'),
('Ramesh', 'Technician', '9000000019', 33000, 2, 'ramesh19@gmail.com', '2023-01-19', 'Evening', 'Chennai', 'Inactive'),
('Pooja', 'Nurse', '9000000020', 27500, 2, 'pooja20@gmail.com', '2023-01-20', 'Night', 'Madurai', 'Active'),

('Kiran', 'Doctor', '9000000021', 87000, 3, 'kiran21@gmail.com', '2023-01-21', 'Morning', 'Trichy', 'Active'),
('Swathi', 'Receptionist', '9000000022', 24000, 1, 'swathi22@gmail.com', '2023-01-22', 'Evening', 'Salem', 'Active'),
('Dinesh', 'Manager', '9000000023', 56000, 1, 'dinesh23@gmail.com', '2023-01-23', 'Night', 'Chennai', 'Active'),
('Revathi', 'Nurse', '9000000024', 28000, 2, 'revathi24@gmail.com', '2023-01-24', 'Morning', 'Madurai', 'Active'),
('Prakash', 'Technician', '9000000025', 34000, 2, 'prakash25@gmail.com', '2023-01-25', 'Evening', 'Trichy', 'Inactive'),

('Geetha', 'Receptionist', '9000000026', 25000, 1, 'geetha26@gmail.com', '2023-01-26', 'Night', 'Salem', 'Active'),
('Saravanan', 'Doctor', '9000000027', 92000, 3, 'saravanan27@gmail.com', '2023-01-27', 'Morning', 'Chennai', 'Active'),
('Asha', 'Nurse', '9000000028', 29000, 2, 'asha28@gmail.com', '2023-01-28', 'Evening', 'Madurai', 'Active'),
('Murali', 'Technician', '9000000029', 35000, 2, 'murali29@gmail.com', '2023-01-29', 'Night', 'Trichy', 'Inactive'),
('Lakshmi', 'Manager', '9000000030', 60000, 1, 'lakshmi30@gmail.com', '2023-01-30', 'Morning', 'Chennai', 'Active');

select * from Staff;

INSERT INTO Staff_Attendance
(staff_id, date, status, check_in_time, check_out_time, working_hours)
VALUES

(1,'2025-05-01','Present','09:00:00','17:00:00',8.00),
(2,'2025-05-01','Present','09:00:00','17:00:00',8.00),
(3,'2025-05-01','Late','09:15:00','17:00:00',7.75),
(4,'2025-05-01','Present','10:00:00','18:00:00',8.00),
(5,'2025-05-01','Absent',NULL,NULL,0.00),
(6,'2025-05-01','Present','08:00:00','16:00:00',8.00),
(7,'2025-05-01','Present','09:00:00','17:00:00',8.00),
(8,'2025-05-01','Late','09:20:00','17:00:00',7.67),
(9,'2025-05-01','Present','10:00:00','18:00:00',8.00),
(10,'2025-05-01','Present','08:30:00','16:30:00',8.00),
(11,'2025-05-01','Present','09:00:00','17:00:00',8.00),
(12,'2025-05-01','Present','09:00:00','17:00:00',8.00),
(13,'2025-05-01','Late','09:10:00','17:00:00',7.83),
(14,'2025-05-01','Present','10:00:00','18:00:00',8.00),
(15,'2025-05-01','Absent',NULL,NULL,0.00),
(16,'2025-05-01','Present','08:00:00','16:00:00',8.00),
(17,'2025-05-01','Present','09:00:00','17:00:00',8.00),
(18,'2025-05-01','Late','09:25:00','17:00:00',7.58),
(19,'2025-05-01','Present','10:00:00','18:00:00',8.00),
(20,'2025-05-01','Present','08:30:00','16:30:00',8.00),
(21,'2025-05-01','Present','09:00:00','17:00:00',8.00),
(22,'2025-05-01','Present','09:00:00','17:00:00',8.00),
(23,'2025-05-01','Late','09:05:00','17:00:00',7.92),
(24,'2025-05-01','Present','10:00:00','18:00:00',8.00),
(25,'2025-05-01','Absent',NULL,NULL,0.00),
(26,'2025-05-01','Present','08:00:00','16:00:00',8.00),
(27,'2025-05-01','Present','09:00:00','17:00:00',8.00),
(28,'2025-05-01','Late','09:30:00','17:00:00',7.50),
(29,'2025-05-01','Present','10:00:00','18:00:00',8.00),
(30,'2025-05-01','Present','08:30:00','16:30:00',8.00),

(1,'2025-05-02','Present','09:00:00','17:00:00',8.00),
(2,'2025-05-02','Present','09:00:00','17:00:00',8.00),
(3,'2025-05-02','Late','09:12:00','17:00:00',7.80),
(4,'2025-05-02','Present','10:00:00','18:00:00',8.00),
(5,'2025-05-02','Absent',NULL,NULL,0.00),
(6,'2025-05-02','Present','08:00:00','16:00:00',8.00),
(7,'2025-05-02','Present','09:00:00','17:00:00',8.00),
(8,'2025-05-02','Late','09:18:00','17:00:00',7.70),
(9,'2025-05-02','Present','10:00:00','18:00:00',8.00),
(10,'2025-05-02','Present','08:30:00','16:30:00',8.00),
(11,'2025-05-02','Present','09:00:00','17:00:00',8.00),
(12,'2025-05-02','Present','09:00:00','17:00:00',8.00),
(13,'2025-05-02','Late','09:08:00','17:00:00',7.87),
(14,'2025-05-02','Present','10:00:00','18:00:00',8.00),
(15,'2025-05-02','Absent',NULL,NULL,0.00),
(16,'2025-05-02','Present','08:00:00','16:00:00',8.00),
(17,'2025-05-02','Present','09:00:00','17:00:00',8.00),
(18,'2025-05-02','Late','09:22:00','17:00:00',7.63),
(19,'2025-05-02','Present','10:00:00','18:00:00',8.00),
(20,'2025-05-02','Present','08:30:00','16:30:00',8.00),
(21,'2025-05-02','Present','09:00:00','17:00:00',8.00),
(22,'2025-05-02','Present','09:00:00','17:00:00',8.00),
(23,'2025-05-02','Late','09:14:00','17:00:00',7.77),
(24,'2025-05-02','Present','10:00:00','18:00:00',8.00),
(25,'2025-05-02','Absent',NULL,NULL,0.00),
(26,'2025-05-02','Present','08:00:00','16:00:00',8.00),
(27,'2025-05-02','Present','09:00:00','17:00:00',8.00),
(28,'2025-05-02','Late','09:16:00','17:00:00',7.73),
(29,'2025-05-02','Present','10:00:00','18:00:00',8.00),
(30,'2025-05-02','Present','08:30:00','16:30:00',8.00),

(1,'2025-05-03','Present','09:00:00','17:00:00',8.00),
(2,'2025-05-03','Present','09:00:00','17:00:00',8.00),
(3,'2025-05-03','Late','09:10:00','17:00:00',7.83),
(4,'2025-05-03','Present','10:00:00','18:00:00',8.00),
(5,'2025-05-03','Absent',NULL,NULL,0.00),
(6,'2025-05-03','Present','08:00:00','16:00:00',8.00),
(7,'2025-05-03','Present','09:00:00','17:00:00',8.00),
(8,'2025-05-03','Late','09:25:00','17:00:00',7.58),
(9,'2025-05-03','Present','10:00:00','18:00:00',8.00),
(10,'2025-05-03','Present','08:30:00','16:30:00',8.00),
(11,'2025-05-03','Present','09:00:00','17:00:00',8.00),
(12,'2025-05-03','Present','09:00:00','17:00:00',8.00),
(13,'2025-05-03','Late','09:12:00','17:00:00',7.80),
(14,'2025-05-03','Present','10:00:00','18:00:00',8.00),
(15,'2025-05-03','Absent',NULL,NULL,0.00),
(16,'2025-05-03','Present','08:00:00','16:00:00',8.00),
(17,'2025-05-03','Present','09:00:00','17:00:00',8.00),
(18,'2025-05-03','Late','09:18:00','17:00:00',7.70),
(19,'2025-05-03','Present','10:00:00','18:00:00',8.00),
(20,'2025-05-03','Present','08:30:00','16:30:00',8.00),
(21,'2025-05-03','Present','09:00:00','17:00:00',8.00),
(22,'2025-05-03','Present','09:00:00','17:00:00',8.00),
(23,'2025-05-03','Late','09:08:00','17:00:00',7.87),
(24,'2025-05-03','Present','10:00:00','18:00:00',8.00),
(25,'2025-05-03','Absent',NULL,NULL,0.00),
(26,'2025-05-03','Present','08:00:00','16:00:00',8.00),
(27,'2025-05-03','Present','09:00:00','17:00:00',8.00),
(28,'2025-05-03','Late','09:22:00','17:00:00',7.63),
(29,'2025-05-03','Present','10:00:00','18:00:00',8.00),
(30,'2025-05-03','Present','08:30:00','16:30:00',8.00),

(1,'2025-05-04','Present','09:00:00','17:00:00',8.00),
(2,'2025-05-04','Present','09:00:00','17:00:00',8.00),
(3,'2025-05-04','Late','09:11:00','17:00:00',7.82),
(4,'2025-05-04','Present','10:00:00','18:00:00',8.00),
(5,'2025-05-04','Absent',NULL,NULL,0.00),
(6,'2025-05-04','Present','08:00:00','16:00:00',8.00),
(7,'2025-05-04','Present','09:00:00','17:00:00',8.00),
(8,'2025-05-04','Late','09:16:00','17:00:00',7.73),
(9,'2025-05-04','Present','10:00:00','18:00:00',8.00),
(10,'2025-05-04','Present','08:30:00','16:30:00',8.00),
(11,'2025-05-04','Present','09:00:00','17:00:00',8.00),
(12,'2025-05-04','Present','09:00:00','17:00:00',8.00),
(13,'2025-05-04','Late','09:09:00','17:00:00',7.85),
(14,'2025-05-04','Present','10:00:00','18:00:00',8.00),
(15,'2025-05-04','Absent',NULL,NULL,0.00),
(16,'2025-05-04','Present','08:00:00','16:00:00',8.00),
(17,'2025-05-04','Present','09:00:00','17:00:00',8.00),
(18,'2025-05-04','Late','09:23:00','17:00:00',7.62),
(19,'2025-05-04','Present','10:00:00','18:00:00',8.00),
(20,'2025-05-04','Present','08:30:00','16:30:00',8.00),
(21,'2025-05-04','Present','09:00:00','17:00:00',8.00),
(22,'2025-05-04','Present','09:00:00','17:00:00',8.00),
(23,'2025-05-04','Late','09:07:00','17:00:00',7.88),
(24,'2025-05-04','Present','10:00:00','18:00:00',8.00),
(25,'2025-05-04','Absent',NULL,NULL,0.00),
(26,'2025-05-04','Present','08:00:00','16:00:00',8.00),
(27,'2025-05-04','Present','09:00:00','17:00:00',8.00),
(28,'2025-05-04','Late','09:24:00','17:00:00',7.60),
(29,'2025-05-04','Present','10:00:00','18:00:00',8.00),
(30,'2025-05-04','Present','08:30:00','16:30:00',8.00),

(1,'2025-05-05','Present','09:00:00','17:00:00',8.00),
(2,'2025-05-05','Present','09:00:00','17:00:00',8.00),
(3,'2025-05-05','Late','09:10:00','17:00:00',7.83),
(4,'2025-05-05','Present','10:00:00','18:00:00',8.00),
(5,'2025-05-05','Absent',NULL,NULL,0.00),
(6,'2025-05-05','Present','08:00:00','16:00:00',8.00),
(7,'2025-05-05','Present','09:00:00','17:00:00',8.00),
(8,'2025-05-05','Late','09:25:00','17:00:00',7.58),
(9,'2025-05-05','Present','10:00:00','18:00:00',8.00),
(10,'2025-05-05','Present','08:30:00','16:30:00',8.00),
(11,'2025-05-05','Present','09:00:00','17:00:00',8.00),
(12,'2025-05-05','Present','09:00:00','17:00:00',8.00),
(13,'2025-05-05','Late','09:12:00','17:00:00',7.80),
(14,'2025-05-05','Present','10:00:00','18:00:00',8.00),
(15,'2025-05-05','Absent',NULL,NULL,0.00),
(16,'2025-05-05','Present','08:00:00','16:00:00',8.00),
(17,'2025-05-05','Present','09:00:00','17:00:00',8.00),
(18,'2025-05-05','Late','09:18:00','17:00:00',7.70),
(19,'2025-05-05','Present','10:00:00','18:00:00',8.00),
(20,'2025-05-05','Present','08:30:00','16:30:00',8.00),
(21,'2025-05-05','Present','09:00:00','17:00:00',8.00),
(22,'2025-05-05','Present','09:00:00','17:00:00',8.00),
(23,'2025-05-05','Late','09:08:00','17:00:00',7.87),
(24,'2025-05-05','Present','10:00:00','18:00:00',8.00),
(25,'2025-05-05','Absent',NULL,NULL,0.00),
(26,'2025-05-05','Present','08:00:00','16:00:00',8.00),
(27,'2025-05-05','Present','09:00:00','17:00:00',8.00),
(28,'2025-05-05','Late','09:22:00','17:00:00',7.63),
(29,'2025-05-05','Present','10:00:00','18:00:00',8.00),
(30,'2025-05-05','Present','08:30:00','16:30:00',8.00);

select * from Staff_Attendance;


ALTER TABLE Appointments
ADD status VARCHAR(20);

INSERT INTO Appointments (patient_id, doctor_id, date, time, status, reason_for_visit, token_number) VALUES
(12,  3,  '2025-05-01', '09:15:00', 'Completed',  'Fever',        23),
(45,  7,  '2025-05-02', '10:30:00', 'Pending',     'Checkup',      5),
(88,  1,  '2025-05-03', '11:00:00', 'Cancelled',   'Consultation', 37),
(134, 9,  '2025-05-04', '13:45:00', 'Completed',   'Follow-up',    12),
(67,  2,  '2025-05-05', '14:20:00', 'Pending',     'Injury',       48),
(23,  5,  '2025-05-06', '09:50:00', 'Completed',   'Fever',        31),
(101, 8,  '2025-05-07', '15:10:00', 'Cancelled',   'Checkup',      19),
(56,  4,  '2025-05-08', '10:05:00', 'Pending',     'Consultation', 7),
(149, 6,  '2025-05-09', '16:30:00', 'Completed',   'Follow-up',    42),
(77,  10, '2025-05-10', '11:55:00', 'Pending',     'Injury',       25),
(33,  3,  '2025-05-11', '09:20:00', 'Completed',   'Fever',        14),
(120, 7,  '2025-05-12', '13:00:00', 'Cancelled',   'Checkup',      38),
(8,   1,  '2025-05-13', '10:40:00', 'Pending',     'Consultation', 2),
(95,  9,  '2025-05-14', '14:55:00', 'Completed',   'Follow-up',    50),
(142, 2,  '2025-05-15', '08:30:00', 'Pending',     'Injury',       11),
(19,  5,  '2025-05-16', '09:10:00', 'Completed',   'Fever',        29),
(73,  8,  '2025-05-17', '12:25:00', 'Cancelled',   'Checkup',      44),
(110, 4,  '2025-05-18', '15:40:00', 'Pending',     'Consultation', 8),
(38,  6,  '2025-05-19', '10:15:00', 'Completed',   'Follow-up',    33),
(127, 10, '2025-05-20', '14:00:00', 'Pending',     'Injury',       17),
(5,   3,  '2025-05-01', '11:30:00', 'Completed',   'Fever',        40),
(82,  7,  '2025-05-02', '09:45:00', 'Pending',     'Checkup',      22),
(147, 1,  '2025-05-03', '13:20:00', 'Cancelled',   'Consultation', 6),
(61,  9,  '2025-05-04', '16:00:00', 'Completed',   'Follow-up',    49),
(28,  2,  '2025-05-05', '10:50:00', 'Pending',     'Injury',       15),
(115, 5,  '2025-05-06', '14:35:00', 'Completed',   'Fever',        36),
(44,  8,  '2025-05-07', '09:05:00', 'Cancelled',   'Checkup',      28),
(132, 4,  '2025-05-08', '12:10:00', 'Pending',     'Consultation', 43),
(17,  6,  '2025-05-09', '15:25:00', 'Completed',   'Follow-up',    10),
(99,  10, '2025-05-10', '10:00:00', 'Pending',     'Injury',       32),
(54,  3,  '2025-05-11', '13:50:00', 'Completed',   'Fever',        21),
(138, 7,  '2025-05-12', '09:30:00', 'Cancelled',   'Checkup',      47),
(26,  1,  '2025-05-13', '11:45:00', 'Pending',     'Consultation', 3),
(107, 9,  '2025-05-14', '14:10:00', 'Completed',   'Follow-up',    39),
(71,  2,  '2025-05-15', '16:20:00', 'Pending',     'Injury',       18),
(15,  5,  '2025-05-16', '10:35:00', 'Completed',   'Fever',        26),
(143, 8,  '2025-05-17', '13:15:00', 'Cancelled',   'Checkup',      9),
(49,  4,  '2025-05-18', '09:55:00', 'Pending',     'Consultation', 45),
(126, 6,  '2025-05-19', '12:40:00', 'Completed',   'Follow-up',    20),
(37,  10, '2025-05-20', '15:05:00', 'Pending',     'Injury',       34),
(90,  3,  '2025-05-01', '10:20:00', 'Completed',   'Fever',        13),
(4,   7,  '2025-05-02', '14:45:00', 'Cancelled',   'Checkup',      41),
(118, 1,  '2025-05-03', '09:00:00', 'Pending',     'Consultation', 27),
(63,  9,  '2025-05-04', '11:15:00', 'Completed',   'Follow-up',    46),
(31,  2,  '2025-05-05', '15:50:00', 'Pending',     'Injury',       16),
(105, 5,  '2025-05-06', '13:30:00', 'Completed',   'Fever',        35),
(58,  8,  '2025-05-07', '10:45:00', 'Cancelled',   'Checkup',      24),
(140, 4,  '2025-05-08', '14:00:00', 'Pending',     'Consultation', 4),
(22,  6,  '2025-05-09', '09:25:00', 'Completed',   'Follow-up',    48),
(111, 10, '2025-05-10', '12:50:00', 'Pending',     'Injury',       30),
(69,  3,  '2025-05-11', '16:10:00', 'Completed',   'Fever',        1),
(14,  7,  '2025-05-12', '10:55:00', 'Cancelled',   'Checkup',      43),
(136, 1,  '2025-05-13', '13:40:00', 'Pending',     'Consultation', 19),
(47,  9,  '2025-05-14', '09:35:00', 'Completed',   'Follow-up',    37),
(122, 2,  '2025-05-15', '15:00:00', 'Pending',     'Injury',       22),
(35,  5,  '2025-05-16', '11:20:00', 'Completed',   'Fever',        50),
(103, 8,  '2025-05-17', '14:30:00', 'Cancelled',   'Checkup',      7),
(78,  4,  '2025-05-18', '10:10:00', 'Pending',     'Consultation', 31),
(11,  6,  '2025-05-19', '13:05:00', 'Completed',   'Follow-up',    44),
(148, 10, '2025-05-20', '16:45:00', 'Pending',     'Injury',       6),
(41,  3,  '2025-05-01', '12:00:00', 'Completed',   'Fever',        28),
(116, 7,  '2025-05-02', '09:40:00', 'Cancelled',   'Checkup',      15),
(29,  1,  '2025-05-03', '14:15:00', 'Pending',     'Consultation', 39),
(97,  9,  '2025-05-04', '10:30:00', 'Completed',   'Follow-up',    11),
(52,  2,  '2025-05-05', '13:55:00', 'Pending',     'Injury',       47),
(144, 5,  '2025-05-06', '09:15:00', 'Completed',   'Fever',        20),
(6,   8,  '2025-05-07', '12:35:00', 'Cancelled',   'Checkup',      33),
(130, 4,  '2025-05-08', '15:20:00', 'Pending',     'Consultation', 8),
(75,  6,  '2025-05-09', '10:00:00', 'Completed',   'Follow-up',    42),
(20,  10, '2025-05-10', '14:40:00', 'Pending',     'Injury',       26),
(108, 3,  '2025-05-11', '09:50:00', 'Completed',   'Fever',        18),
(64,  7,  '2025-05-12', '13:25:00', 'Cancelled',   'Checkup',      36),
(3,   1,  '2025-05-13', '16:05:00', 'Pending',     'Consultation', 49),
(139, 9,  '2025-05-14', '11:10:00', 'Completed',   'Follow-up',    5),
(50,  2,  '2025-05-15', '14:50:00', 'Pending',     'Injury',       40),
(117, 5,  '2025-05-16', '09:30:00', 'Completed',   'Fever',        14),
(43,  8,  '2025-05-17', '12:15:00', 'Cancelled',   'Checkup',      32),
(131, 4,  '2025-05-18', '15:35:00', 'Pending',     'Consultation', 23),
(18,  6,  '2025-05-19', '10:20:00', 'Completed',   'Follow-up',    45),
(100, 10, '2025-05-20', '13:45:00', 'Pending',     'Injury',       9),
(57,  3,  '2025-05-01', '11:05:00', 'Completed',   'Fever',        38),
(145, 7,  '2025-05-02', '14:20:00', 'Cancelled',   'Checkup',      17),
(30,  1,  '2025-05-03', '09:45:00', 'Pending',     'Consultation', 29),
(113, 9,  '2025-05-04', '12:30:00', 'Completed',   'Follow-up',    3),
(68,  2,  '2025-05-05', '16:00:00', 'Pending',     'Injury',       46),
(7,   5,  '2025-05-06', '10:40:00', 'Completed',   'Fever',        21),
(128, 8,  '2025-05-07', '13:10:00', 'Cancelled',   'Checkup',      34),
(46,  4,  '2025-05-08', '09:20:00', 'Pending',     'Consultation', 10),
(150, 6,  '2025-05-09', '15:45:00', 'Completed',   'Follow-up',    27),
(84,  10, '2025-05-10', '11:00:00', 'Pending',     'Injury',       41),
(21,  3,  '2025-05-11', '14:25:00', 'Completed',   'Fever',        16),
(109, 7,  '2025-05-12', '09:55:00', 'Cancelled',   'Checkup',      50),
(72,  1,  '2025-05-13', '12:45:00', 'Pending',     'Consultation', 24),
(25,  9,  '2025-05-14', '16:15:00', 'Completed',   'Follow-up',    7),
(146, 2,  '2025-05-15', '10:30:00', 'Pending',     'Injury',       35),
(39,  5,  '2025-05-16', '13:00:00', 'Completed',   'Fever',        12),
(119, 8,  '2025-05-17', '15:20:00', 'Cancelled',   'Checkup',      43),
(83,  4,  '2025-05-18', '09:10:00', 'Pending',     'Consultation', 2),
(10,  6,  '2025-05-19', '11:40:00', 'Completed',   'Follow-up',    48),
(137, 10, '2025-05-20', '14:05:00', 'Pending',     'Injury',       19),
(55,  3,  '2025-05-01', '10:50:00', 'Completed',   'Fever',        30),
(16,  7,  '2025-05-02', '13:35:00', 'Cancelled',   'Checkup',      6),
(141, 1,  '2025-05-03', '16:25:00', 'Pending',     'Consultation', 44),
(79,  9,  '2025-05-04', '09:00:00', 'Completed',   'Follow-up',    22),
(24,  2,  '2025-05-05', '12:20:00', 'Pending',     'Injury',       37),
(112, 5,  '2025-05-06', '15:55:00', 'Completed',   'Fever',        13),
(60,  8,  '2025-05-07', '10:15:00', 'Cancelled',   'Checkup',      25),
(2,   4,  '2025-05-08', '13:40:00', 'Pending',     'Consultation', 49),
(135, 6,  '2025-05-09', '09:05:00', 'Completed',   'Follow-up',    31),
(86,  10, '2025-05-10', '12:00:00', 'Pending',     'Injury',       8),
(40,  3,  '2025-05-11', '15:15:00', 'Completed',   'Fever',        39),
(123, 7,  '2025-05-12', '10:35:00', 'Cancelled',   'Checkup',      20),
(76,  1,  '2025-05-13', '13:55:00', 'Pending',     'Consultation', 4),
(13,  9,  '2025-05-14', '09:20:00', 'Completed',   'Follow-up',    46),
(102, 2,  '2025-05-15', '12:40:00', 'Pending',     'Injury',       28),
(59,  5,  '2025-05-16', '16:00:00', 'Completed',   'Fever',        15),
(133, 8,  '2025-05-17', '10:00:00', 'Cancelled',   'Checkup',      33),
(27,  4,  '2025-05-18', '14:20:00', 'Pending',     'Consultation', 47),
(114, 6,  '2025-05-19', '09:40:00', 'Completed',   'Follow-up',    11),
(48,  10, '2025-05-20', '13:10:00', 'Pending',     'Injury',       42),
(91,  3,  '2025-05-01', '11:50:00', 'Completed',   'Fever',        26),
(36,  7,  '2025-05-02', '15:10:00', 'Cancelled',   'Checkup',      38),
(124, 1,  '2025-05-03', '10:25:00', 'Pending',     'Consultation', 18),
(66,  9,  '2025-05-04', '13:00:00', 'Completed',   'Follow-up',    50),
(9,   2,  '2025-05-05', '16:40:00', 'Pending',     'Injury',       7),
(150, 5,  '2025-05-06', '09:55:00', 'Completed',   'Fever',        34),
(104, 8,  '2025-05-07', '12:05:00', 'Cancelled',   'Checkup',      16),
(53,  4,  '2025-05-08', '15:30:00', 'Pending',     'Consultation', 40),
(1,   6,  '2025-05-09', '10:55:00', 'Completed',   'Follow-up',    23),
(129, 10, '2025-05-10', '14:15:00', 'Pending',     'Injury',       5),
(74,  3,  '2025-05-11', '09:35:00', 'Completed',   'Fever',        45),
(32,  7,  '2025-05-12', '12:55:00', 'Cancelled',   'Checkup',      29),
(121, 1,  '2025-05-13', '16:20:00', 'Pending',     'Consultation', 13),
(80,  9,  '2025-05-14', '10:10:00', 'Completed',   'Follow-up',    36),
(26,  2,  '2025-05-15', '13:30:00', 'Pending',     'Injury',       1),
(143, 5,  '2025-05-16', '09:00:00', 'Completed',   'Fever',        48),
(62,  8,  '2025-05-17', '11:25:00', 'Cancelled',   'Checkup',      24),
(7,   4,  '2025-05-18', '14:50:00', 'Pending',     'Consultation', 10),
(125, 6,  '2025-05-19', '10:05:00', 'Completed',   'Follow-up',    32),
(85,  10, '2025-05-20', '13:20:00', 'Pending',     'Injury',       43),
(34,  3,  '2025-05-01', '12:40:00', 'Completed',   'Fever',        17),
(106, 7,  '2025-05-02', '15:55:00', 'Cancelled',   'Checkup',      41),
(51,  1,  '2025-05-03', '09:15:00', 'Pending',     'Consultation', 27),
(147, 9,  '2025-05-04', '11:35:00', 'Completed',   'Follow-up',    9),
(70,  2,  '2025-05-05', '14:00:00', 'Pending',     'Injury',       44),
(18,  5,  '2025-05-06', '10:30:00', 'Completed',   'Fever',        21),
(118, 8,  '2025-05-07', '13:45:00', 'Cancelled',   'Checkup',      35),
(65,  4,  '2025-05-08', '09:00:00', 'Pending',     'Consultation', 6),
(3,   6,  '2025-05-09', '12:15:00', 'Completed',   'Follow-up',    49),
(140, 10, '2025-05-10', '15:40:00', 'Pending',     'Injury',       14),
(89,  3,  '2025-05-11', '10:00:00', 'Completed',   'Fever',        37),
(42,  7,  '2025-05-12', '14:20:00', 'Cancelled',   'Checkup',      25),
(115, 1,  '2025-05-13', '09:40:00', 'Pending',     'Consultation', 3),
(74,  9,  '2025-05-14', '12:00:00', 'Completed',   'Follow-up',    46),
(29,  2,  '2025-05-15', '15:25:00', 'Pending',     'Injury',       20),
(98,  5,  '2025-05-16', '10:45:00', 'Completed',   'Fever',        38),
(11,  8,  '2025-05-17', '13:05:00', 'Cancelled',   'Checkup',      12),
(137, 4,  '2025-05-18', '16:30:00', 'Pending',     'Consultation', 30),
(55,  6,  '2025-05-19', '09:20:00', 'Completed',   'Follow-up',    47),
(93,  10, '2025-05-20', '12:35:00', 'Pending',     'Injury',       22),
(148, 3,  '2025-05-01', '11:00:00', 'Completed',   'Fever',        8),
(16,  7,  '2025-05-02', '14:30:00', 'Cancelled',   'Checkup',      40),
(81,  1,  '2025-05-03', '10:15:00', 'Pending',     'Consultation', 19),
(130, 9,  '2025-05-04', '13:50:00', 'Completed',   'Follow-up',    33),
(44,  2,  '2025-05-05', '09:30:00', 'Pending',     'Injury',       50),
(119, 5,  '2025-05-06', '12:45:00', 'Completed',   'Fever',        4),
(38,  8,  '2025-05-07', '16:10:00', 'Cancelled',   'Checkup',      26),
(107, 4,  '2025-05-08', '10:35:00', 'Pending',     'Consultation', 39),
(63,  6,  '2025-05-09', '13:20:00', 'Completed',   'Follow-up',    16),
(19,  10, '2025-05-10', '09:05:00', 'Pending',     'Injury',       42),
(144, 3,  '2025-05-11', '11:40:00', 'Completed',   'Fever',        11),
(87,  7,  '2025-05-12', '15:00:00', 'Cancelled',   'Checkup',      28),
(22,  1,  '2025-05-13', '10:20:00', 'Pending',     'Consultation', 45),
(111, 9,  '2025-05-14', '13:40:00', 'Completed',   'Follow-up',    2),
(56,  2,  '2025-05-15', '16:55:00', 'Pending',     'Injury',       36),
(31,  5,  '2025-05-16', '09:50:00', 'Completed',   'Fever',        24),
(126, 8,  '2025-05-17', '12:10:00', 'Cancelled',   'Checkup',      48),
(69,  4,  '2025-05-18', '15:30:00', 'Pending',     'Consultation', 7),
(14,  6,  '2025-05-19', '10:50:00', 'Completed',   'Follow-up',    31),
(139, 10, '2025-05-20', '14:10:00', 'Pending',     'Injury',       15),
(96,  3,  '2025-05-01', '13:15:00', 'Completed',   'Fever',        43),
(50,  7,  '2025-05-02', '09:35:00', 'Cancelled',   'Checkup',      27),
(123, 1,  '2025-05-03', '12:00:00', 'Pending',     'Consultation', 10),
(77,  9,  '2025-05-04', '15:15:00', 'Completed',   'Follow-up',    34),
(28,  2,  '2025-05-05', '10:40:00', 'Pending',     'Injury',       18),
(105, 5,  '2025-05-06', '14:00:00', 'Completed',   'Fever',        46),
(47,  8,  '2025-05-07', '09:25:00', 'Cancelled',   'Checkup',      5),
(134, 4,  '2025-05-08', '12:50:00', 'Pending',     'Consultation', 29),
(82,  6,  '2025-05-09', '16:05:00', 'Completed',   'Follow-up',    41),
(25,  10, '2025-05-10', '10:20:00', 'Pending',     'Injury',       13),
(149, 3,  '2025-05-11', '13:35:00', 'Completed',   'Fever',        35),
(71,  7,  '2025-05-12', '09:00:00', 'Cancelled',   'Checkup',      6),
(4,   1,  '2025-05-13', '11:20:00', 'Pending',     'Consultation', 49),
(127, 9,  '2025-05-14', '14:45:00', 'Completed',   'Follow-up',    23),
(53,  2,  '2025-05-15', '10:05:00', 'Pending',     'Injury',       37),
(116, 5,  '2025-05-16', '13:25:00', 'Completed',   'Fever',        1),
(35,  8,  '2025-05-17', '16:40:00', 'Cancelled',   'Checkup',      44),
(103, 4,  '2025-05-18', '09:55:00', 'Pending',     'Consultation', 20),
(78,  6,  '2025-05-19', '12:20:00', 'Completed',   'Follow-up',    32),
(20,  10, '2025-05-20', '15:35:00', 'Pending',     'Injury',       14),
(142, 3,  '2025-05-01', '10:00:00', 'Completed',   'Fever',        47),
(61,  7,  '2025-05-02', '13:15:00', 'Cancelled',   'Checkup',      9),
(8,   1,  '2025-05-03', '16:35:00', 'Pending',     'Consultation', 25),
(117, 9,  '2025-05-04', '09:50:00', 'Completed',   'Follow-up',    38),
(73,  2,  '2025-05-05', '12:05:00', 'Pending',     'Injury',       3),
(30,  5,  '2025-05-06', '15:20:00', 'Completed',   'Fever',        50),
(109, 8,  '2025-05-07', '10:45:00', 'Cancelled',   'Checkup',      21),
(57,  4,  '2025-05-08', '14:00:00', 'Pending',     'Consultation', 42),
(2,   6,  '2025-05-09', '09:15:00', 'Completed',   'Follow-up',    16),
(132, 10, '2025-05-10', '11:30:00', 'Pending',     'Injury',       30),
(46,  3,  '2025-05-11', '14:50:00', 'Completed',   'Fever',        8),
(121, 7,  '2025-05-12', '10:10:00', 'Cancelled',   'Checkup',      40),
(86,  1,  '2025-05-13', '13:25:00', 'Pending',     'Consultation', 17),
(37,  9,  '2025-05-14', '16:50:00', 'Completed',   'Follow-up',    44),
(110, 2,  '2025-05-15', '09:10:00', 'Pending',     'Injury',       26),
(64,  5,  '2025-05-16', '12:30:00', 'Completed',   'Fever',        11),
(15,  8,  '2025-05-17', '15:50:00', 'Cancelled',   'Checkup',      33),
(136, 4,  '2025-05-18', '10:30:00', 'Pending',     'Consultation', 48),
(92,  6,  '2025-05-19', '13:45:00', 'Completed',   'Follow-up',    4),
(41,  10, '2025-05-20', '09:30:00', 'Pending',     'Injury',       39),
(128, 3,  '2025-05-01', '12:55:00', 'Completed',   'Fever',        22),
(68,  7,  '2025-05-02', '16:15:00', 'Cancelled',   'Checkup',      36),
(5,   1,  '2025-05-03', '10:35:00', 'Pending',     'Consultation', 12),
(124, 9,  '2025-05-04', '14:55:00', 'Completed',   'Follow-up',    45),
(79,  2,  '2025-05-05', '09:20:00', 'Pending',     'Injury',       7),
(33,  5,  '2025-05-06', '11:35:00', 'Completed',   'Fever',        28),
(113, 8,  '2025-05-07', '15:00:00', 'Cancelled',   'Checkup',      19),
(60,  4,  '2025-05-08', '10:20:00', 'Pending',     'Consultation', 43),
(147, 6,  '2025-05-09', '13:40:00', 'Completed',   'Follow-up',    6),
(94,  10, '2025-05-10', '16:00:00', 'Pending',     'Injury',       34),
(49,  3,  '2025-05-11', '09:55:00', 'Completed',   'Fever',        27),
(138, 7,  '2025-05-12', '13:10:00', 'Cancelled',   'Checkup',      15),
(17,  1,  '2025-05-13', '16:30:00', 'Pending',     'Consultation', 41),
(100, 9,  '2025-05-14', '10:50:00', 'Completed',   'Follow-up',    18),
(54,  2,  '2025-05-15', '14:10:00', 'Pending',     'Injury',       50),
(146, 5,  '2025-05-16', '09:00:00', 'Completed',   'Fever',        2),
(43,  8,  '2025-05-17', '11:15:00', 'Cancelled',   'Checkup',      46),
(120, 4,  '2025-05-18', '14:35:00', 'Pending',     'Consultation', 24),
(76,  6,  '2025-05-19', '10:00:00', 'Completed',   'Follow-up',    35),
(27,  10, '2025-05-20', '13:20:00', 'Pending',     'Injury',       10),
(108, 3,  '2025-05-01', '11:40:00', 'Completed',   'Fever',        29),
(52,  7,  '2025-05-02', '15:00:00', 'Cancelled',   'Checkup',      42),
(135, 1,  '2025-05-03', '09:20:00', 'Pending',     'Consultation', 13),
(83,  9,  '2025-05-04', '12:40:00', 'Completed',   'Follow-up',    48),
(21,  2,  '2025-05-05', '16:00:00', 'Pending',     'Injury',       31),
(112, 5,  '2025-05-06', '10:15:00', 'Completed',   'Fever',        5),
(67,  8,  '2025-05-07', '13:35:00', 'Cancelled',   'Checkup',      37),
(13,  4,  '2025-05-08', '09:00:00', 'Pending',     'Consultation', 20),
(141, 6,  '2025-05-09', '11:50:00', 'Completed',   'Follow-up',    44),
(88,  10, '2025-05-10', '15:10:00', 'Pending',     'Injury',       16),
(39,  3,  '2025-05-11', '10:30:00', 'Completed',   'Fever',        32),
(122, 7,  '2025-05-12', '14:45:00', 'Cancelled',   'Checkup',      49),
(75,  1,  '2025-05-13', '09:05:00', 'Pending',     'Consultation', 23),
(23,  9,  '2025-05-14', '12:25:00', 'Completed',   'Follow-up',    40),
(143, 2,  '2025-05-15', '15:45:00', 'Pending',     'Injury',       8),
(58,  5,  '2025-05-16', '10:05:00', 'Completed',   'Fever',        25),
(133, 8,  '2025-05-17', '13:20:00', 'Cancelled',   'Checkup',      47),
(90,  4,  '2025-05-18', '16:40:00', 'Pending',     'Consultation', 3),
(48,  6,  '2025-05-19', '09:35:00', 'Completed',   'Follow-up',    38),
(114, 10, '2025-05-20', '12:50:00', 'Pending',     'Injury',       21),
(66,  3,  '2025-05-01', '15:05:00', 'Completed',   'Fever',        33),
(129, 7,  '2025-05-02', '10:20:00', 'Cancelled',   'Checkup',      11),
(84,  1,  '2025-05-03', '13:40:00', 'Pending',     'Consultation', 26),
(9,   9,  '2025-05-04', '09:00:00', 'Completed',   'Follow-up',    43),
(102, 2,  '2025-05-05', '11:20:00', 'Pending',     'Injury',       14),
(59,  5,  '2025-05-06', '14:40:00', 'Completed',   'Fever',        39),
(6,   8,  '2025-05-07', '10:00:00', 'Cancelled',   'Checkup',      1),
(131, 4,  '2025-05-08', '13:15:00', 'Pending',     'Consultation', 30),
(80,  6,  '2025-05-09', '16:35:00', 'Completed',   'Follow-up',    17),
(34,  10, '2025-05-10', '09:50:00', 'Pending',     'Injury',       45),
(145, 3,  '2025-05-11', '12:05:00', 'Completed',   'Fever',        9),
(97,  7,  '2025-05-12', '15:25:00', 'Cancelled',   'Checkup',      36),
(12,  1,  '2025-05-13', '10:45:00', 'Pending',     'Consultation', 28),
(118, 9,  '2025-05-14', '14:00:00', 'Completed',   'Follow-up',    50),
(72,  2,  '2025-05-15', '09:15:00', 'Pending',     'Injury',       6),
(26,  5,  '2025-05-16', '12:30:00', 'Completed',   'Fever',        41),
(104, 8,  '2025-05-17', '15:50:00', 'Cancelled',   'Checkup',      22),
(45,  4,  '2025-05-18', '10:10:00', 'Pending',     'Consultation', 34),
(126, 6,  '2025-05-19', '13:30:00', 'Completed',   'Follow-up',    7),
(91,  10, '2025-05-20', '16:50:00', 'Pending',     'Injury',       19),
(36,  3,  '2025-05-01', '09:40:00', 'Completed',   'Fever',        46),
(150, 7,  '2025-05-02', '12:55:00', 'Cancelled',   'Checkup',      24),
(93,  1,  '2025-05-03', '16:10:00', 'Pending',     'Consultation', 15),
(40,  9,  '2025-05-04', '10:30:00', 'Completed',   'Follow-up',    48),
(116, 2,  '2025-05-05', '13:50:00', 'Pending',     'Injury',       32),
(70,  5,  '2025-05-06', '09:10:00', 'Completed',   'Fever',        10),
(10,  8,  '2025-05-07', '11:30:00', 'Cancelled',   'Checkup',      27),
(139, 4,  '2025-05-08', '14:50:00', 'Pending',     'Consultation', 35),
(87,  6,  '2025-05-09', '10:05:00', 'Completed',   'Follow-up',    12),
(32,  10, '2025-05-10', '13:20:00', 'Pending',     'Injury',       44),
(111, 3,  '2025-05-11', '16:40:00', 'Completed',   'Fever',        20),
(65,  7,  '2025-05-12', '09:55:00', 'Cancelled',   'Checkup',      37),
(18,  1,  '2025-05-13', '12:15:00', 'Pending',     'Consultation', 4),
(142, 9,  '2025-05-14', '15:35:00', 'Completed',   'Follow-up',    29),
(99,  2,  '2025-05-15', '10:55:00', 'Pending',     'Injury',       13),
(53,  5,  '2025-05-16', '14:15:00', 'Completed',   'Fever',        42),
(130, 8,  '2025-05-17', '09:30:00', 'Cancelled',   'Checkup',      18),
(77,  4,  '2025-05-18', '12:45:00', 'Pending',     'Consultation', 31),
(24,  6,  '2025-05-19', '16:00:00', 'Completed',   'Follow-up',    49),
(106, 10, '2025-05-20', '10:20:00', 'Pending',     'Injury',       23),
(62,  3,  '2025-05-01', '13:35:00', 'Completed',   'Fever',        5),
(17,  7,  '2025-05-02', '16:50:00', 'Cancelled',   'Checkup',      38),
(144, 1,  '2025-05-03', '09:10:00', 'Pending',     'Consultation', 16),
(95,  9,  '2025-05-04', '11:30:00', 'Completed',   'Follow-up',    43),
(46,  2,  '2025-05-05', '14:45:00', 'Pending',     'Injury',       21),
(123, 5,  '2025-05-06', '10:00:00', 'Completed',   'Fever',        47),
(81,  8,  '2025-05-07', '13:20:00', 'Cancelled',   'Checkup',      2),
(29,  4,  '2025-05-08', '16:40:00', 'Pending',     'Consultation', 40),
(148, 6,  '2025-05-09', '09:55:00', 'Completed',   'Follow-up',    26),
(96,  10, '2025-05-10', '12:10:00', 'Pending',     'Injury',       11),
(51,  3,  '2025-05-11', '15:30:00', 'Completed',   'Fever',        33),
(137, 7,  '2025-05-12', '10:45:00', 'Cancelled',   'Checkup',      45),
(86,  1,  '2025-05-13', '14:05:00', 'Pending',     'Consultation', 8),
(43,  9,  '2025-05-14', '09:25:00', 'Completed',   'Follow-up',    36),
(119, 2,  '2025-05-15', '12:40:00', 'Pending',     'Injury',       1),
(74,  5,  '2025-05-16', '16:00:00', 'Completed',   'Fever',        28),
(11,  8,  '2025-05-17', '10:15:00', 'Cancelled',   'Checkup',      50),
(127, 4,  '2025-05-18', '13:35:00', 'Pending',     'Consultation', 17),
(85,  6,  '2025-05-19', '09:00:00', 'Completed',   'Follow-up',    39),
(38,  10, '2025-05-20', '11:20:00', 'Pending',     'Injury',       25),
(149, 3,  '2025-05-01', '14:40:00', 'Completed',   'Fever',        7),
(101, 7,  '2025-05-02', '09:55:00', 'Cancelled',   'Checkup',      34),
(55,  1,  '2025-05-03', '12:10:00', 'Pending',     'Consultation', 22),
(28,  9,  '2025-05-04', '15:30:00', 'Completed',   'Follow-up',    46),
(136, 2,  '2025-05-05', '10:50:00', 'Pending',     'Injury',       3);

select * from Appointments;

select count(*) from Appointments;

INSERT INTO Appointment_Status (status_name, description) VALUES
('Pending', 'Appointment is scheduled but not yet completed'),
('Completed', 'Appointment successfully completed'),
('Cancelled', 'Appointment cancelled by patient or doctor'),
('No Show', 'Patient did not attend the appointment'),
('Rescheduled', 'Appointment moved to another date/time'),
('In Progress', 'Appointment currently ongoing');

select * from Appointment_Status;

INSERT INTO Doctor_Reviews (doctor_id, patient_id, rating, comments, review_date, review_title, response_from_doctor) VALUES
(1,  23,  5, 'Excellent service',       '2025-05-01', 'Highly Recommended',   'Glad you are satisfied'),
(2,  87,  4, 'Very helpful doctor',     '2025-05-02', 'Great Doctor',         'Thank you for your feedback'),
(3,  142, 3, 'Average experience',      '2025-05-03', 'Okay Service',         'We will improve our service'),
(4,  56,  5, 'Good treatment',          '2025-05-04', 'Great Doctor',         'Glad you are satisfied'),
(5,  110, 2, 'Not satisfied',           '2025-05-05', 'Needs Improvement',    'We will improve our service'),
(6,  34,  4, 'Very helpful doctor',     '2025-05-06', 'Good Experience',      'Thank you for your feedback'),
(7,  78,  5, 'Excellent service',       '2025-05-07', 'Highly Recommended',   'Glad you are satisfied'),
(8,  129, 3, 'Average experience',      '2025-05-08', 'Okay Service',         'We will improve our service'),
(9,  15,  4, 'Good treatment',          '2025-05-09', 'Good Experience',      'Thank you for your feedback'),
(10, 67,  5, 'Excellent service',       '2025-05-10', 'Highly Recommended',   'Glad you are satisfied'),
(1,  103, 2, 'Not satisfied',           '2025-05-11', 'Needs Improvement',    'We will improve our service'),
(2,  48,  4, 'Very helpful doctor',     '2025-05-12', 'Great Doctor',         'Thank you for your feedback'),
(3,  91,  5, 'Excellent service',       '2025-05-13', 'Highly Recommended',   'Glad you are satisfied'),
(4,  136, 3, 'Average experience',      '2025-05-14', 'Okay Service',         'We will improve our service'),
(5,  22,  4, 'Good treatment',          '2025-05-15', 'Good Experience',      'Thank you for your feedback'),
(6,  75,  1, 'Not satisfied',           '2025-05-16', 'Needs Improvement',    'We will improve our service'),
(7,  118, 5, 'Excellent service',       '2025-05-17', 'Highly Recommended',   'Glad you are satisfied'),
(8,  39,  4, 'Very helpful doctor',     '2025-05-18', 'Great Doctor',         'Thank you for your feedback'),
(9,  84,  3, 'Average experience',      '2025-05-19', 'Okay Service',         'We will improve our service'),
(10, 147, 5, 'Excellent service',       '2025-05-20', 'Highly Recommended',   'Glad you are satisfied'),
(1,  61,  4, 'Good treatment',          '2025-05-21', 'Good Experience',      'Thank you for your feedback'),
(2,  109, 2, 'Not satisfied',           '2025-05-22', 'Needs Improvement',    'We will improve our service'),
(3,  27,  5, 'Excellent service',       '2025-05-23', 'Highly Recommended',   'Glad you are satisfied'),
(4,  82,  4, 'Very helpful doctor',     '2025-05-24', 'Great Doctor',         'Thank you for your feedback'),
(5,  144, 3, 'Average experience',      '2025-05-25', 'Okay Service',         'We will improve our service'),
(6,  18,  5, 'Good treatment',          '2025-05-26', 'Good Experience',      'Glad you are satisfied'),
(7,  99,  4, 'Very helpful doctor',     '2025-05-27', 'Great Doctor',         'Thank you for your feedback'),
(8,  55,  1, 'Not satisfied',           '2025-05-28', 'Needs Improvement',    'We will improve our service'),
(9,  126, 5, 'Excellent service',       '2025-05-29', 'Highly Recommended',   'Glad you are satisfied'),
(10, 43,  4, 'Good treatment',          '2025-05-30', 'Good Experience',      'Thank you for your feedback'),
(1,  138, 3, 'Average experience',      '2025-05-01', 'Okay Service',         'We will improve our service'),
(2,  70,  5, 'Excellent service',       '2025-05-02', 'Highly Recommended',   'Glad you are satisfied'),
(3,  113, 4, 'Very helpful doctor',     '2025-05-03', 'Great Doctor',         'Thank you for your feedback'),
(4,  6,   2, 'Not satisfied',           '2025-05-04', 'Needs Improvement',    'We will improve our service'),
(5,  88,  5, 'Excellent service',       '2025-05-05', 'Highly Recommended',   'Glad you are satisfied'),
(6,  131, 3, 'Average experience',      '2025-05-06', 'Okay Service',         'We will improve our service'),
(7,  45,  4, 'Good treatment',          '2025-05-07', 'Good Experience',      'Thank you for your feedback'),
(8,  102, 5, 'Excellent service',       '2025-05-08', 'Highly Recommended',   'Glad you are satisfied'),
(9,  29,  4, 'Very helpful doctor',     '2025-05-09', 'Great Doctor',         'Thank you for your feedback'),
(10, 77,  3, 'Average experience',      '2025-05-10', 'Okay Service',         'We will improve our service'),
(1,  120, 5, 'Excellent service',       '2025-05-11', 'Highly Recommended',   'Glad you are satisfied'),
(2,  14,  2, 'Not satisfied',           '2025-05-12', 'Needs Improvement',    'We will improve our service'),
(3,  149, 4, 'Good treatment',          '2025-05-13', 'Good Experience',      'Thank you for your feedback'),
(4,  63,  5, 'Excellent service',       '2025-05-14', 'Highly Recommended',   'Glad you are satisfied'),
(5,  107, 3, 'Average experience',      '2025-05-15', 'Okay Service',         'We will improve our service'),
(6,  37,  4, 'Very helpful doctor',     '2025-05-16', 'Great Doctor',         'Thank you for your feedback'),
(7,  93,  1, 'Not satisfied',           '2025-05-17', 'Needs Improvement',    'We will improve our service'),
(8,  141, 5, 'Excellent service',       '2025-05-18', 'Highly Recommended',   'Glad you are satisfied'),
(9,  52,  4, 'Good treatment',          '2025-05-19', 'Good Experience',      'Thank you for your feedback'),
(10, 116, 3, 'Average experience',      '2025-05-20', 'Okay Service',         'We will improve our service'),
(1,  8,   5, 'Excellent service',       '2025-05-21', 'Highly Recommended',   'Glad you are satisfied'),
(2,  134, 4, 'Very helpful doctor',     '2025-05-22', 'Great Doctor',         'Thank you for your feedback'),
(3,  71,  2, 'Not satisfied',           '2025-05-23', 'Needs Improvement',    'We will improve our service'),
(4,  25,  5, 'Excellent service',       '2025-05-24', 'Highly Recommended',   'Glad you are satisfied'),
(5,  96,  3, 'Average experience',      '2025-05-25', 'Okay Service',         'We will improve our service'),
(6,  148, 4, 'Good treatment',          '2025-05-26', 'Good Experience',      'Thank you for your feedback'),
(7,  33,  5, 'Excellent service',       '2025-05-27', 'Highly Recommended',   'Glad you are satisfied'),
(8,  80,  4, 'Very helpful doctor',     '2025-05-28', 'Great Doctor',         'Thank you for your feedback'),
(9,  123, 1, 'Not satisfied',           '2025-05-29', 'Needs Improvement',    'We will improve our service'),
(10, 47,  5, 'Excellent service',       '2025-05-30', 'Highly Recommended',   'Glad you are satisfied'),
(1,  111, 3, 'Average experience',      '2025-05-01', 'Okay Service',         'We will improve our service'),
(2,  59,  4, 'Good treatment',          '2025-05-02', 'Good Experience',      'Thank you for your feedback'),
(3,  19,  5, 'Excellent service',       '2025-05-03', 'Highly Recommended',   'Glad you are satisfied'),
(4,  145, 2, 'Not satisfied',           '2025-05-04', 'Needs Improvement',    'We will improve our service'),
(5,  74,  4, 'Very helpful doctor',     '2025-05-05', 'Great Doctor',         'Thank you for your feedback'),
(6,  117, 3, 'Average experience',      '2025-05-06', 'Okay Service',         'We will improve our service'),
(7,  41,  5, 'Excellent service',       '2025-05-07', 'Highly Recommended',   'Glad you are satisfied'),
(8,  86,  4, 'Good treatment',          '2025-05-08', 'Good Experience',      'Thank you for your feedback'),
(9,  130, 5, 'Excellent service',       '2025-05-09', 'Highly Recommended',   'Glad you are satisfied'),
(10, 3,   3, 'Average experience',      '2025-05-10', 'Okay Service',         'We will improve our service'),
(1,  92,  4, 'Very helpful doctor',     '2025-05-11', 'Great Doctor',         'Thank you for your feedback'),
(2,  137, 1, 'Not satisfied',           '2025-05-12', 'Needs Improvement',    'We will improve our service'),
(3,  64,  5, 'Excellent service',       '2025-05-13', 'Highly Recommended',   'Glad you are satisfied'),
(4,  108, 4, 'Good treatment',          '2025-05-14', 'Good Experience',      'Thank you for your feedback'),
(5,  31,  3, 'Average experience',      '2025-05-15', 'Okay Service',         'We will improve our service'),
(6,  79,  5, 'Excellent service',       '2025-05-16', 'Highly Recommended',   'Glad you are satisfied'),
(7,  150, 4, 'Very helpful doctor',     '2025-05-17', 'Great Doctor',         'Thank you for your feedback'),
(8,  21,  2, 'Not satisfied',           '2025-05-18', 'Needs Improvement',    'We will improve our service'),
(9,  97,  5, 'Excellent service',       '2025-05-19', 'Highly Recommended',   'Glad you are satisfied'),
(10, 44,  3, 'Average experience',      '2025-05-20', 'Okay Service',         'We will improve our service'),
(1,  128, 4, 'Good treatment',          '2025-05-21', 'Good Experience',      'Thank you for your feedback'),
(2,  53,  5, 'Excellent service',       '2025-05-22', 'Highly Recommended',   'Glad you are satisfied'),
(3,  105, 4, 'Very helpful doctor',     '2025-05-23', 'Great Doctor',         'Thank you for your feedback'),
(4,  16,  1, 'Not satisfied',           '2025-05-24', 'Needs Improvement',    'We will improve our service'),
(5,  139, 5, 'Excellent service',       '2025-05-25', 'Highly Recommended',   'Glad you are satisfied'),
(6,  68,  3, 'Average experience',      '2025-05-26', 'Okay Service',         'We will improve our service'),
(7,  114, 4, 'Good treatment',          '2025-05-27', 'Good Experience',      'Thank you for your feedback'),
(8,  36,  5, 'Excellent service',       '2025-05-28', 'Highly Recommended',   'Glad you are satisfied'),
(9,  89,  4, 'Very helpful doctor',     '2025-05-29', 'Great Doctor',         'Thank you for your feedback'),
(10, 143, 2, 'Not satisfied',           '2025-05-30', 'Needs Improvement',    'We will improve our service'),
(1,  57,  5, 'Excellent service',       '2025-05-01', 'Highly Recommended',   'Glad you are satisfied'),
(2,  100, 3, 'Average experience',      '2025-05-02', 'Okay Service',         'We will improve our service'),
(3,  11,  4, 'Good treatment',          '2025-05-03', 'Good Experience',      'Thank you for your feedback'),
(4,  132, 5, 'Excellent service',       '2025-05-04', 'Highly Recommended',   'Glad you are satisfied'),
(5,  66,  4, 'Very helpful doctor',     '2025-05-05', 'Great Doctor',         'Thank you for your feedback'),
(6,  119, 1, 'Not satisfied',           '2025-05-06', 'Needs Improvement',    'We will improve our service'),
(7,  49,  5, 'Excellent service',       '2025-05-07', 'Highly Recommended',   'Glad you are satisfied'),
(8,  94,  3, 'Average experience',      '2025-05-08', 'Okay Service',         'We will improve our service'),
(9,  146, 4, 'Good treatment',          '2025-05-09', 'Good Experience',      'Thank you for your feedback'),
(10, 30,  5, 'Excellent service',       '2025-05-10', 'Highly Recommended',   'Glad you are satisfied'),
(1,  73,  4, 'Very helpful doctor',     '2025-05-11', 'Great Doctor',         'Thank you for your feedback'),
(2,  125, 2, 'Not satisfied',           '2025-05-12', 'Needs Improvement',    'We will improve our service'),
(3,  40,  5, 'Excellent service',       '2025-05-13', 'Highly Recommended',   'Glad you are satisfied'),
(4,  98,  3, 'Average experience',      '2025-05-14', 'Okay Service',         'We will improve our service'),
(5,  12,  4, 'Good treatment',          '2025-05-15', 'Good Experience',      'Thank you for your feedback'),
(6,  140, 5, 'Excellent service',       '2025-05-16', 'Highly Recommended',   'Glad you are satisfied'),
(7,  60,  4, 'Very helpful doctor',     '2025-05-17', 'Great Doctor',         'Thank you for your feedback'),
(8,  104, 1, 'Not satisfied',           '2025-05-18', 'Needs Improvement',    'We will improve our service'),
(9,  35,  5, 'Excellent service',       '2025-05-19', 'Highly Recommended',   'Glad you are satisfied'),
(10, 83,  3, 'Average experience',      '2025-05-20', 'Okay Service',         'We will improve our service'),
(1,  127, 4, 'Good treatment',          '2025-05-21', 'Good Experience',      'Thank you for your feedback'),
(2,  46,  5, 'Excellent service',       '2025-05-22', 'Highly Recommended',   'Glad you are satisfied'),
(3,  115, 4, 'Very helpful doctor',     '2025-05-23', 'Great Doctor',         'Thank you for your feedback'),
(4,  7,   2, 'Not satisfied',           '2025-05-24', 'Needs Improvement',    'We will improve our service'),
(5,  90,  5, 'Excellent service',       '2025-05-25', 'Highly Recommended',   'Glad you are satisfied'),
(6,  135, 3, 'Average experience',      '2025-05-26', 'Okay Service',         'We will improve our service'),
(7,  26,  4, 'Good treatment',          '2025-05-27', 'Good Experience',      'Thank you for your feedback'),
(8,  72,  5, 'Excellent service',       '2025-05-28', 'Highly Recommended',   'Glad you are satisfied'),
(9,  118, 4, 'Very helpful doctor',     '2025-05-29', 'Great Doctor',         'Thank you for your feedback'),
(10, 50,  1, 'Not satisfied',           '2025-05-30', 'Needs Improvement',    'We will improve our service'),
(1,  142, 5, 'Excellent service',       '2025-05-01', 'Highly Recommended',   'Glad you are satisfied'),
(2,  17,  3, 'Average experience',      '2025-05-02', 'Okay Service',         'We will improve our service'),
(3,  76,  4, 'Good treatment',          '2025-05-03', 'Good Experience',      'Thank you for your feedback'),
(4,  121, 5, 'Excellent service',       '2025-05-04', 'Highly Recommended',   'Glad you are satisfied'),
(5,  58,  4, 'Very helpful doctor',     '2025-05-05', 'Great Doctor',         'Thank you for your feedback'),
(6,  101, 2, 'Not satisfied',           '2025-05-06', 'Needs Improvement',    'We will improve our service'),
(7,  38,  5, 'Excellent service',       '2025-05-07', 'Highly Recommended',   'Glad you are satisfied'),
(8,  85,  3, 'Average experience',      '2025-05-08', 'Okay Service',         'We will improve our service'),
(9,  133, 4, 'Good treatment',          '2025-05-09', 'Good Experience',      'Thank you for your feedback'),
(10, 24,  5, 'Excellent service',       '2025-05-10', 'Highly Recommended',   'Glad you are satisfied'),
(1,  69,  4, 'Very helpful doctor',     '2025-05-11', 'Great Doctor',         'Thank you for your feedback'),
(2,  112, 1, 'Not satisfied',           '2025-05-12', 'Needs Improvement',    'We will improve our service'),
(3,  54,  5, 'Excellent service',       '2025-05-13', 'Highly Recommended',   'Glad you are satisfied'),
(4,  95,  3, 'Average experience',      '2025-05-14', 'Okay Service',         'We will improve our service'),
(5,  148, 4, 'Good treatment',          '2025-05-15', 'Good Experience',      'Thank you for your feedback'),
(6,  32,  5, 'Excellent service',       '2025-05-16', 'Highly Recommended',   'Glad you are satisfied'),
(7,  81,  4, 'Very helpful doctor',     '2025-05-17', 'Great Doctor',         'Thank you for your feedback'),
(8,  126, 2, 'Not satisfied',           '2025-05-18', 'Needs Improvement',    'We will improve our service'),
(9,  20,  5, 'Excellent service',       '2025-05-19', 'Highly Recommended',   'Glad you are satisfied'),
(10, 109, 3, 'Average experience',      '2025-05-20', 'Okay Service',         'We will improve our service'),
(1,  62,  4, 'Good treatment',          '2025-05-21', 'Good Experience',      'Thank you for your feedback'),
(2,  144, 5, 'Excellent service',       '2025-05-22', 'Highly Recommended',   'Glad you are satisfied'),
(3,  87,  4, 'Very helpful doctor',     '2025-05-23', 'Great Doctor',         'Thank you for your feedback'),
(4,  28,  1, 'Not satisfied',           '2025-05-24', 'Needs Improvement',    'We will improve our service'),
(5,  103, 5, 'Excellent service',       '2025-05-25', 'Highly Recommended',   'Glad you are satisfied'),
(6,  45,  3, 'Average experience',      '2025-05-26', 'Okay Service',         'We will improve our service'),
(7,  136, 4, 'Good treatment',          '2025-05-27', 'Good Experience',      'Thank you for your feedback'),
(8,  70,  5, 'Excellent service',       '2025-05-28', 'Highly Recommended',   'Glad you are satisfied'),
(9,  13,  4, 'Very helpful doctor',     '2025-05-29', 'Great Doctor',         'Thank you for your feedback'),
(10, 129, 2, 'Not satisfied',           '2025-05-30', 'Needs Improvement',    'We will improve our service'),
(1,  47,  5, 'Excellent service',       '2025-05-01', 'Highly Recommended',   'Glad you are satisfied'),
(2,  96,  3, 'Average experience',      '2025-05-02', 'Okay Service',         'We will improve our service'),
(3,  139, 4, 'Good treatment',          '2025-05-03', 'Good Experience',      'Thank you for your feedback'),
(4,  51,  5, 'Excellent service',       '2025-05-04', 'Highly Recommended',   'Glad you are satisfied'),
(5,  116, 4, 'Very helpful doctor',     '2025-05-05', 'Great Doctor',         'Thank you for your feedback'),
(6,  9,   1, 'Not satisfied',           '2025-05-06', 'Needs Improvement',    'We will improve our service'),
(7,  78,  5, 'Excellent service',       '2025-05-07', 'Highly Recommended',   'Glad you are satisfied'),
(8,  122, 3, 'Average experience',      '2025-05-08', 'Okay Service',         'We will improve our service'),
(9,  43,  4, 'Good treatment',          '2025-05-09', 'Good Experience',      'Thank you for your feedback'),
(10, 150, 5, 'Excellent service',       '2025-05-10', 'Highly Recommended',   'Glad you are satisfied');

select * from  Doctor_Reviews;

INSERT INTO Treatments (patient_id, doctor_id, diagnosis, treatment_details, date, severity_level, follow_up_date, notes) VALUES
(47, 3, 'Hypertension', 'Blood pressure monitoring and lifestyle modification', '2024-07-04', 'Mild', '2024-07-11', 'Patient responding well to treatment'),
(23, 16, 'Type 2 Diabetes', 'Metformin 500mg twice daily, dietary counseling', '2025-08-24', 'Moderate', '2025-09-07', 'Monitor blood glucose weekly'),
(26, 17, 'Asthma', 'Salbutamol inhaler and corticosteroid therapy', '2024-02-06', 'Moderate', '2024-02-27', 'Avoid trigger foods and stress'),
(46, 4, 'Pneumonia', 'Amoxicillin 875mg, rest and fluids', '2025-07-16', 'Severe', '2025-08-15', 'Referred to specialist for further evaluation'),
(25, 20, 'Migraine', 'Sumatriptan 50mg, rest in dark room', '2024-12-08', 'Mild', '2025-01-22', 'Follow-up labs ordered'),
(1, 7, 'Osteoarthritis', 'Ibuprofen 400mg, physiotherapy sessions', '2025-03-04', 'Moderate', '2025-05-03', 'Patient educated on medication adherence'),
(24, 11, 'Gastroenteritis', 'Oral rehydration salts, bland diet advised', '2025-12-16', 'Mild', '2026-03-16', 'Family history noted, increased monitoring'),
(32, 10, 'Anxiety Disorder', 'Cognitive behavioral therapy, Sertraline 50mg', '2024-10-08', 'Moderate', '2024-10-15', 'Stress reduction techniques advised'),
(19, 13, 'Hypothyroidism', 'Levothyroxine 50mcg daily', '2025-08-08', 'Mild', '2025-08-22', 'Patient tolerating medication well'),
(46, 19, 'Urinary Tract Infection', 'Nitrofurantoin 100mg, increased water intake', '2025-09-05', 'Mild', '2025-09-26', 'Dietary plan and chart provided'),
(29, 1, 'Coronary Artery Disease', 'Aspirin 75mg, Atorvastatin, cardiac rehab', '2025-11-13', 'Critical', '2025-12-13', 'Physiotherapy referral given'),
(37, 12, 'Chronic Kidney Disease', 'Dietary restriction, blood pressure management', '2025-02-23', 'Severe', '2025-04-09', 'Reassess in 4 weeks'),
(31, 7, 'Rheumatoid Arthritis', 'Methotrexate 10mg weekly, Folic acid', '2025-08-22', 'Moderate', '2025-10-21', 'Patient instructed on self-monitoring'),
(1, 3, 'Depression', 'Fluoxetine 20mg, psychotherapy sessions', '2024-05-11', 'Moderate', '2024-08-09', 'Imaging results reviewed with patient'),
(33, 7, 'Appendicitis', 'Surgical appendectomy performed successfully', '2025-06-10', 'Critical', '2025-06-17', 'Allergy to penicillin noted in record'),
(20, 1, 'Bronchitis', 'Azithromycin 500mg, steam inhalation', '2025-11-25', 'Mild', '2025-12-09', 'Reviewed with senior physician on duty'),
(22, 8, 'Anemia', 'Ferrous sulfate 325mg, dietary iron increase', '2025-03-01', 'Moderate', '2025-03-22', 'Wound healing satisfactorily'),
(3, 17, 'Sinusitis', 'Amoxicillin-Clavulanate, nasal saline irrigation', '2025-10-06', 'Mild', '2025-11-05', 'Patient reports significant improvement'),
(38, 6, 'Hyperthyroidism', 'Carbimazole 20mg, beta-blocker prescribed', '2024-03-21', 'Moderate', '2024-05-05', 'Medication dose adjusted after review'),
(25, 8, 'GERD', 'Omeprazole 20mg, dietary modifications advised', '2025-06-22', 'Mild', '2025-08-21', 'Sleep hygiene counseled'),
(22, 18, 'Dengue Fever', 'IV fluids, paracetamol, close monitoring', '2025-09-22', 'Severe', '2025-12-21', 'Weight management plan discussed'),
(9, 10, 'Psoriasis', 'Topical corticosteroids, UV phototherapy', '2025-12-05', 'Moderate', '2025-12-12', 'Smoking cessation strongly advised'),
(39, 4, 'Epilepsy', 'Phenytoin 300mg, seizure precautions given', '2024-03-31', 'Severe', '2024-04-14', 'Alcohol restriction recommended'),
(30, 11, 'Celiac Disease', 'Strict gluten-free diet, vitamin supplements', '2025-08-14', 'Moderate', '2025-09-04', 'Vaccination history updated'),
(42, 8, 'Obesity', 'Caloric restriction, structured exercise program', '2024-09-21', 'Moderate', '2024-10-21', 'Occupational therapy recommended'),
(42, 8, 'Atrial Fibrillation', 'Warfarin, rate control medications prescribed', '2025-01-09', 'Severe', '2025-02-23', 'Pain scale reported 4 out of 10'),
(20, 14, 'Lumbar Disc Herniation', 'Physical therapy, Diclofenac 75mg', '2024-04-16', 'Moderate', '2024-06-15', 'Patient ambulatory and stable'),
(41, 12, 'Chickenpox', 'Acyclovir 800mg, antihistamine cream applied', '2025-06-05', 'Mild', '2025-09-03', 'Discharge planned for next week'),
(27, 10, 'Malaria', 'Artemether-Lumefantrine 6-dose regimen', '2025-07-16', 'Severe', '2025-07-23', 'No adverse drug reactions observed'),
(34, 4, 'Cataract', 'Surgical phacoemulsification scheduled', '2024-03-14', 'Moderate', '2024-03-28', 'Repeat ECG scheduled next visit'),
(45, 17, 'Hypertension', 'Blood pressure monitoring and lifestyle modification', '2025-07-06', 'Mild', '2025-07-27', 'Patient responding well to treatment'),
(29, 10, 'Type 2 Diabetes', 'Metformin 500mg twice daily, dietary counseling', '2024-05-21', 'Moderate', '2024-06-20', 'Monitor blood glucose weekly'),
(50, 18, 'Asthma', 'Salbutamol inhaler and corticosteroid therapy', '2024-10-25', 'Moderate', '2024-12-09', 'Avoid trigger foods and stress'),
(12, 8, 'Pneumonia', 'Amoxicillin 875mg, rest and fluids', '2024-08-07', 'Severe', '2024-10-06', 'Referred to specialist for further evaluation'),
(36, 5, 'Migraine', 'Sumatriptan 50mg, rest in dark room', '2024-10-13', 'Mild', '2025-01-11', 'Follow-up labs ordered'),
(40, 2, 'Osteoarthritis', 'Ibuprofen 400mg, physiotherapy sessions', '2024-07-14', 'Moderate', '2024-07-21', 'Patient educated on medication adherence'),
(41, 4, 'Gastroenteritis', 'Oral rehydration salts, bland diet advised', '2024-12-17', 'Mild', '2024-12-31', 'Family history noted, increased monitoring'),
(1, 18, 'Anxiety Disorder', 'Cognitive behavioral therapy, Sertraline 50mg', '2024-06-03', 'Moderate', '2024-06-24', 'Stress reduction techniques advised'),
(41, 4, 'Hypothyroidism', 'Levothyroxine 50mcg daily', '2025-09-04', 'Mild', '2025-10-04', 'Patient tolerating medication well'),
(21, 19, 'Urinary Tract Infection', 'Nitrofurantoin 100mg, increased water intake', '2024-03-11', 'Mild', '2024-04-25', 'Dietary plan and chart provided'),
(28, 2, 'Coronary Artery Disease', 'Aspirin 75mg, Atorvastatin, cardiac rehab', '2025-07-18', 'Critical', '2025-09-16', 'Physiotherapy referral given'),
(45, 1, 'Chronic Kidney Disease', 'Dietary restriction, blood pressure management', '2024-09-05', 'Severe', '2024-12-04', 'Reassess in 4 weeks'),
(22, 12, 'Rheumatoid Arthritis', 'Methotrexate 10mg weekly, Folic acid', '2024-07-17', 'Moderate', '2024-07-24', 'Patient instructed on self-monitoring'),
(9, 19, 'Depression', 'Fluoxetine 20mg, psychotherapy sessions', '2024-11-20', 'Moderate', '2024-12-04', 'Imaging results reviewed with patient'),
(20, 9, 'Appendicitis', 'Surgical appendectomy performed successfully', '2024-12-15', 'Critical', '2025-01-05', 'Allergy to penicillin noted in record'),
(41, 10, 'Bronchitis', 'Azithromycin 500mg, steam inhalation', '2024-02-18', 'Mild', '2024-03-19', 'Reviewed with senior physician on duty'),
(35, 1, 'Anemia', 'Ferrous sulfate 325mg, dietary iron increase', '2024-08-08', 'Moderate', '2024-09-22', 'Wound healing satisfactorily'),
(40, 9, 'Sinusitis', 'Amoxicillin-Clavulanate, nasal saline irrigation', '2025-05-17', 'Mild', '2025-07-16', 'Patient reports significant improvement'),
(13, 6, 'Hyperthyroidism', 'Carbimazole 20mg, beta-blocker prescribed', '2025-10-01', 'Moderate', '2025-12-30', 'Medication dose adjusted after review'),
(23, 8, 'GERD', 'Omeprazole 20mg, dietary modifications advised', '2024-05-09', 'Mild', '2024-05-16', 'Sleep hygiene counseled'),
(16, 20, 'Dengue Fever', 'IV fluids, paracetamol, close monitoring', '2025-02-14', 'Severe', '2025-02-28', 'Weight management plan discussed'),
(9, 20, 'Psoriasis', 'Topical corticosteroids, UV phototherapy', '2025-09-03', 'Moderate', '2025-09-24', 'Smoking cessation strongly advised'),
(19, 18, 'Epilepsy', 'Phenytoin 300mg, seizure precautions given', '2025-05-01', 'Severe', '2025-05-31', 'Alcohol restriction recommended'),
(48, 4, 'Celiac Disease', 'Strict gluten-free diet, vitamin supplements', '2025-09-07', 'Moderate', '2025-10-22', 'Vaccination history updated'),
(21, 9, 'Obesity', 'Caloric restriction, structured exercise program', '2025-03-12', 'Moderate', '2025-05-11', 'Occupational therapy recommended'),
(15, 12, 'Atrial Fibrillation', 'Warfarin, rate control medications prescribed', '2025-06-27', 'Severe', '2025-09-25', 'Pain scale reported 4 out of 10'),
(21, 12, 'Lumbar Disc Herniation', 'Physical therapy, Diclofenac 75mg', '2024-02-26', 'Moderate', '2024-03-04', 'Patient ambulatory and stable'),
(12, 7, 'Chickenpox', 'Acyclovir 800mg, antihistamine cream applied', '2024-10-02', 'Mild', '2024-10-16', 'Discharge planned for next week'),
(12, 14, 'Malaria', 'Artemether-Lumefantrine 6-dose regimen', '2025-01-12', 'Severe', '2025-02-02', 'No adverse drug reactions observed'),
(45, 4, 'Cataract', 'Surgical phacoemulsification scheduled', '2024-09-21', 'Moderate', '2024-10-21', 'Repeat ECG scheduled next visit'),
(1, 10, 'Hypertension', 'Blood pressure monitoring and lifestyle modification', '2024-01-21', 'Mild', '2024-03-06', 'Patient responding well to treatment'),
(2, 13, 'Type 2 Diabetes', 'Metformin 500mg twice daily, dietary counseling', '2025-02-21', 'Moderate', '2025-04-22', 'Monitor blood glucose weekly'),
(8, 6, 'Asthma', 'Salbutamol inhaler and corticosteroid therapy', '2025-02-06', 'Moderate', '2025-05-07', 'Avoid trigger foods and stress'),
(7, 5, 'Pneumonia', 'Amoxicillin 875mg, rest and fluids', '2025-05-19', 'Severe', '2025-05-26', 'Referred to specialist for further evaluation'),
(48, 19, 'Migraine', 'Sumatriptan 50mg, rest in dark room', '2024-10-06', 'Mild', '2024-10-20', 'Follow-up labs ordered'),
(3, 7, 'Osteoarthritis', 'Ibuprofen 400mg, physiotherapy sessions', '2024-08-05', 'Moderate', '2024-08-26', 'Patient educated on medication adherence'),
(41, 9, 'Gastroenteritis', 'Oral rehydration salts, bland diet advised', '2025-08-12', 'Mild', '2025-09-11', 'Family history noted, increased monitoring'),
(50, 18, 'Anxiety Disorder', 'Cognitive behavioral therapy, Sertraline 50mg', '2024-09-18', 'Moderate', '2024-11-02', 'Stress reduction techniques advised'),
(30, 7, 'Hypothyroidism', 'Levothyroxine 50mcg daily', '2025-04-14', 'Mild', '2025-06-13', 'Patient tolerating medication well'),
(27, 13, 'Urinary Tract Infection', 'Nitrofurantoin 100mg, increased water intake', '2024-06-19', 'Mild', '2024-09-17', 'Dietary plan and chart provided'),
(10, 3, 'Coronary Artery Disease', 'Aspirin 75mg, Atorvastatin, cardiac rehab', '2025-09-14', 'Critical', '2025-09-21', 'Physiotherapy referral given'),
(10, 19, 'Chronic Kidney Disease', 'Dietary restriction, blood pressure management', '2024-01-01', 'Severe', '2024-01-15', 'Reassess in 4 weeks'),
(35, 17, 'Rheumatoid Arthritis', 'Methotrexate 10mg weekly, Folic acid', '2025-12-09', 'Moderate', '2025-12-30', 'Patient instructed on self-monitoring'),
(18, 12, 'Depression', 'Fluoxetine 20mg, psychotherapy sessions', '2025-02-08', 'Moderate', '2025-03-10', 'Imaging results reviewed with patient'),
(7, 7, 'Appendicitis', 'Surgical appendectomy performed successfully', '2024-07-14', 'Critical', '2024-08-28', 'Allergy to penicillin noted in record'),
(28, 14, 'Bronchitis', 'Azithromycin 500mg, steam inhalation', '2024-04-27', 'Mild', '2024-06-26', 'Reviewed with senior physician on duty'),
(26, 15, 'Anemia', 'Ferrous sulfate 325mg, dietary iron increase', '2025-08-03', 'Moderate', '2025-11-01', 'Wound healing satisfactorily'),
(35, 9, 'Sinusitis', 'Amoxicillin-Clavulanate, nasal saline irrigation', '2025-05-03', 'Mild', '2025-05-10', 'Patient reports significant improvement'),
(1, 1, 'Hyperthyroidism', 'Carbimazole 20mg, beta-blocker prescribed', '2025-07-01', 'Moderate', '2025-07-15', 'Medication dose adjusted after review'),
(17, 4, 'GERD', 'Omeprazole 20mg, dietary modifications advised', '2024-05-13', 'Mild', '2024-06-03', 'Sleep hygiene counseled'),
(27, 3, 'Dengue Fever', 'IV fluids, paracetamol, close monitoring', '2025-07-16', 'Severe', '2025-08-15', 'Weight management plan discussed'),
(40, 1, 'Psoriasis', 'Topical corticosteroids, UV phototherapy', '2025-11-28', 'Moderate', '2026-01-12', 'Smoking cessation strongly advised'),
(10, 15, 'Epilepsy', 'Phenytoin 300mg, seizure precautions given', '2025-07-17', 'Severe', '2025-09-15', 'Alcohol restriction recommended'),
(14, 2, 'Celiac Disease', 'Strict gluten-free diet, vitamin supplements', '2025-10-22', 'Moderate', '2026-01-20', 'Vaccination history updated'),
(38, 1, 'Obesity', 'Caloric restriction, structured exercise program', '2024-08-29', 'Moderate', '2024-09-05', 'Occupational therapy recommended'),
(35, 20, 'Atrial Fibrillation', 'Warfarin, rate control medications prescribed', '2025-05-10', 'Severe', '2025-05-24', 'Pain scale reported 4 out of 10'),
(22, 19, 'Lumbar Disc Herniation', 'Physical therapy, Diclofenac 75mg', '2024-06-19', 'Moderate', '2024-07-10', 'Patient ambulatory and stable'),
(11, 5, 'Chickenpox', 'Acyclovir 800mg, antihistamine cream applied', '2025-05-21', 'Mild', '2025-06-20', 'Discharge planned for next week'),
(9, 14, 'Malaria', 'Artemether-Lumefantrine 6-dose regimen', '2024-08-08', 'Severe', '2024-09-22', 'No adverse drug reactions observed'),
(47, 3, 'Cataract', 'Surgical phacoemulsification scheduled', '2025-07-01', 'Moderate', '2025-08-30', 'Repeat ECG scheduled next visit'),
(49, 18, 'Hypertension', 'Blood pressure monitoring and lifestyle modification', '2025-05-04', 'Mild', '2025-08-02', 'Patient responding well to treatment'),
(8, 11, 'Type 2 Diabetes', 'Metformin 500mg twice daily, dietary counseling', '2025-03-04', 'Moderate', '2025-03-11', 'Monitor blood glucose weekly'),
(3, 5, 'Asthma', 'Salbutamol inhaler and corticosteroid therapy', '2024-10-08', 'Moderate', '2024-10-22', 'Avoid trigger foods and stress'),
(37, 5, 'Pneumonia', 'Amoxicillin 875mg, rest and fluids', '2025-11-25', 'Severe', '2025-12-16', 'Referred to specialist for further evaluation'),
(12, 16, 'Migraine', 'Sumatriptan 50mg, rest in dark room', '2025-01-12', 'Mild', '2025-02-11', 'Follow-up labs ordered'),
(30, 2, 'Osteoarthritis', 'Ibuprofen 400mg, physiotherapy sessions', '2024-11-15', 'Moderate', '2024-12-30', 'Patient educated on medication adherence'),
(37, 11, 'Gastroenteritis', 'Oral rehydration salts, bland diet advised', '2024-11-16', 'Mild', '2025-01-15', 'Family history noted, increased monitoring'),
(50, 19, 'Anxiety Disorder', 'Cognitive behavioral therapy, Sertraline 50mg', '2025-12-22', 'Moderate', '2026-03-22', 'Stress reduction techniques advised'),
(27, 8, 'Hypothyroidism', 'Levothyroxine 50mcg daily', '2025-10-14', 'Mild', '2025-10-21', 'Patient tolerating medication well'),
(42, 1, 'Urinary Tract Infection', 'Nitrofurantoin 100mg, increased water intake', '2024-08-15', 'Mild', '2024-08-29', 'Dietary plan and chart provided'),
(33, 6, 'Coronary Artery Disease', 'Aspirin 75mg, Atorvastatin, cardiac rehab', '2025-06-04', 'Critical', '2025-06-25', 'Physiotherapy referral given'),
(48, 12, 'Chronic Kidney Disease', 'Dietary restriction, blood pressure management', '2024-10-21', 'Severe', '2024-11-20', 'Reassess in 4 weeks'),
(29, 8, 'Rheumatoid Arthritis', 'Methotrexate 10mg weekly, Folic acid', '2024-07-15', 'Moderate', '2024-08-29', 'Patient instructed on self-monitoring'),
(46, 1, 'Depression', 'Fluoxetine 20mg, psychotherapy sessions', '2025-03-15', 'Moderate', '2025-05-14', 'Imaging results reviewed with patient'),
(16, 8, 'Appendicitis', 'Surgical appendectomy performed successfully', '2025-07-17', 'Critical', '2025-10-15', 'Allergy to penicillin noted in record'),
(11, 18, 'Bronchitis', 'Azithromycin 500mg, steam inhalation', '2024-08-30', 'Mild', '2024-09-06', 'Reviewed with senior physician on duty'),
(14, 5, 'Anemia', 'Ferrous sulfate 325mg, dietary iron increase', '2024-06-04', 'Moderate', '2024-06-18', 'Wound healing satisfactorily'),
(30, 2, 'Sinusitis', 'Amoxicillin-Clavulanate, nasal saline irrigation', '2024-01-01', 'Mild', '2024-01-22', 'Patient reports significant improvement'),
(29, 13, 'Hyperthyroidism', 'Carbimazole 20mg, beta-blocker prescribed', '2025-11-12', 'Moderate', '2025-12-12', 'Medication dose adjusted after review'),
(1, 7, 'GERD', 'Omeprazole 20mg, dietary modifications advised', '2025-09-13', 'Mild', '2025-10-28', 'Sleep hygiene counseled'),
(2, 19, 'Dengue Fever', 'IV fluids, paracetamol, close monitoring', '2025-06-29', 'Severe', '2025-08-28', 'Weight management plan discussed'),
(8, 9, 'Psoriasis', 'Topical corticosteroids, UV phototherapy', '2024-07-26', 'Moderate', '2024-10-24', 'Smoking cessation strongly advised'),
(42, 11, 'Epilepsy', 'Phenytoin 300mg, seizure precautions given', '2024-01-31', 'Severe', '2024-02-07', 'Alcohol restriction recommended'),
(44, 9, 'Celiac Disease', 'Strict gluten-free diet, vitamin supplements', '2025-03-19', 'Moderate', '2025-04-02', 'Vaccination history updated'),
(36, 1, 'Obesity', 'Caloric restriction, structured exercise program', '2024-10-17', 'Moderate', '2024-11-07', 'Occupational therapy recommended'),
(22, 17, 'Atrial Fibrillation', 'Warfarin, rate control medications prescribed', '2025-09-03', 'Severe', '2025-10-03', 'Pain scale reported 4 out of 10'),
(30, 10, 'Lumbar Disc Herniation', 'Physical therapy, Diclofenac 75mg', '2024-09-13', 'Moderate', '2024-10-28', 'Patient ambulatory and stable'),
(43, 19, 'Chickenpox', 'Acyclovir 800mg, antihistamine cream applied', '2024-01-01', 'Mild', '2024-03-01', 'Discharge planned for next week'),
(2, 16, 'Malaria', 'Artemether-Lumefantrine 6-dose regimen', '2024-12-21', 'Severe', '2025-03-21', 'No adverse drug reactions observed'),
(28, 4, 'Cataract', 'Surgical phacoemulsification scheduled', '2024-08-13', 'Moderate', '2024-08-20', 'Repeat ECG scheduled next visit'),
(24, 7, 'Hypertension', 'Blood pressure monitoring and lifestyle modification', '2024-05-05', 'Mild', '2024-05-19', 'Patient responding well to treatment'),
(37, 19, 'Type 2 Diabetes', 'Metformin 500mg twice daily, dietary counseling', '2024-05-02', 'Moderate', '2024-05-23', 'Monitor blood glucose weekly'),
(32, 12, 'Asthma', 'Salbutamol inhaler and corticosteroid therapy', '2025-08-17', 'Moderate', '2025-09-16', 'Avoid trigger foods and stress'),
(4, 15, 'Pneumonia', 'Amoxicillin 875mg, rest and fluids', '2024-02-02', 'Severe', '2024-03-18', 'Referred to specialist for further evaluation'),
(37, 19, 'Migraine', 'Sumatriptan 50mg, rest in dark room', '2025-09-18', 'Mild', '2025-11-17', 'Follow-up labs ordered'),
(37, 2, 'Osteoarthritis', 'Ibuprofen 400mg, physiotherapy sessions', '2024-10-31', 'Moderate', '2025-01-29', 'Patient educated on medication adherence'),
(24, 14, 'Gastroenteritis', 'Oral rehydration salts, bland diet advised', '2025-03-20', 'Mild', '2025-03-27', 'Family history noted, increased monitoring'),
(1, 18, 'Anxiety Disorder', 'Cognitive behavioral therapy, Sertraline 50mg', '2024-06-01', 'Moderate', '2024-06-15', 'Stress reduction techniques advised'),
(32, 1, 'Hypothyroidism', 'Levothyroxine 50mcg daily', '2024-07-07', 'Mild', '2024-07-28', 'Patient tolerating medication well'),
(1, 3, 'Urinary Tract Infection', 'Nitrofurantoin 100mg, increased water intake', '2024-09-18', 'Mild', '2024-10-18', 'Dietary plan and chart provided'),
(18, 19, 'Coronary Artery Disease', 'Aspirin 75mg, Atorvastatin, cardiac rehab', '2024-08-17', 'Critical', '2024-10-01', 'Physiotherapy referral given'),
(40, 14, 'Chronic Kidney Disease', 'Dietary restriction, blood pressure management', '2025-03-29', 'Severe', '2025-05-28', 'Reassess in 4 weeks'),
(6, 11, 'Rheumatoid Arthritis', 'Methotrexate 10mg weekly, Folic acid', '2025-11-29', 'Moderate', '2026-02-27', 'Patient instructed on self-monitoring'),
(13, 3, 'Depression', 'Fluoxetine 20mg, psychotherapy sessions', '2025-05-05', 'Moderate', '2025-05-12', 'Imaging results reviewed with patient'),
(50, 14, 'Appendicitis', 'Surgical appendectomy performed successfully', '2025-05-07', 'Critical', '2025-05-21', 'Allergy to penicillin noted in record'),
(44, 1, 'Bronchitis', 'Azithromycin 500mg, steam inhalation', '2025-12-12', 'Mild', '2026-01-02', 'Reviewed with senior physician on duty'),
(30, 13, 'Anemia', 'Ferrous sulfate 325mg, dietary iron increase', '2024-03-11', 'Moderate', '2024-04-10', 'Wound healing satisfactorily'),
(20, 10, 'Sinusitis', 'Amoxicillin-Clavulanate, nasal saline irrigation', '2025-08-26', 'Mild', '2025-10-10', 'Patient reports significant improvement'),
(31, 15, 'Hyperthyroidism', 'Carbimazole 20mg, beta-blocker prescribed', '2025-04-09', 'Moderate', '2025-06-08', 'Medication dose adjusted after review'),
(1, 9, 'GERD', 'Omeprazole 20mg, dietary modifications advised', '2024-07-13', 'Mild', '2024-10-11', 'Sleep hygiene counseled'),
(15, 16, 'Dengue Fever', 'IV fluids, paracetamol, close monitoring', '2025-05-22', 'Severe', '2025-05-29', 'Weight management plan discussed'),
(24, 4, 'Psoriasis', 'Topical corticosteroids, UV phototherapy', '2025-02-05', 'Moderate', '2025-02-19', 'Smoking cessation strongly advised'),
(41, 11, 'Epilepsy', 'Phenytoin 300mg, seizure precautions given', '2025-10-30', 'Severe', '2025-11-20', 'Alcohol restriction recommended'),
(14, 15, 'Celiac Disease', 'Strict gluten-free diet, vitamin supplements', '2025-05-24', 'Moderate', '2025-06-23', 'Vaccination history updated'),
(9, 11, 'Obesity', 'Caloric restriction, structured exercise program', '2025-03-30', 'Moderate', '2025-05-14', 'Occupational therapy recommended'),
(39, 9, 'Atrial Fibrillation', 'Warfarin, rate control medications prescribed', '2024-02-28', 'Severe', '2024-04-28', 'Pain scale reported 4 out of 10'),
(5, 19, 'Lumbar Disc Herniation', 'Physical therapy, Diclofenac 75mg', '2024-10-07', 'Moderate', '2025-01-05', 'Patient ambulatory and stable'),
(25, 19, 'Chickenpox', 'Acyclovir 800mg, antihistamine cream applied', '2024-06-22', 'Mild', '2024-06-29', 'Discharge planned for next week'),
(42, 13, 'Malaria', 'Artemether-Lumefantrine 6-dose regimen', '2024-10-25', 'Severe', '2024-11-08', 'No adverse drug reactions observed'),
(46, 17, 'Cataract', 'Surgical phacoemulsification scheduled', '2025-07-11', 'Moderate', '2025-08-01', 'Repeat ECG scheduled next visit'),
(22, 12, 'Hypertension', 'Blood pressure monitoring and lifestyle modification', '2025-05-21', 'Mild', '2025-06-20', 'Patient responding well to treatment'),
(10, 7, 'Type 2 Diabetes', 'Metformin 500mg twice daily, dietary counseling', '2024-08-12', 'Moderate', '2024-09-26', 'Monitor blood glucose weekly'),
(41, 20, 'Asthma', 'Salbutamol inhaler and corticosteroid therapy', '2025-03-05', 'Moderate', '2025-05-04', 'Avoid trigger foods and stress'),
(37, 3, 'Pneumonia', 'Amoxicillin 875mg, rest and fluids', '2024-12-14', 'Severe', '2025-03-14', 'Referred to specialist for further evaluation'),
(32, 12, 'Migraine', 'Sumatriptan 50mg, rest in dark room', '2024-10-26', 'Mild', '2024-11-02', 'Follow-up labs ordered'),
(26, 5, 'Osteoarthritis', 'Ibuprofen 400mg, physiotherapy sessions', '2025-02-24', 'Moderate', '2025-03-10', 'Patient educated on medication adherence'),
(48, 4, 'Gastroenteritis', 'Oral rehydration salts, bland diet advised', '2025-11-14', 'Mild', '2025-12-05', 'Family history noted, increased monitoring'),
(20, 4, 'Anxiety Disorder', 'Cognitive behavioral therapy, Sertraline 50mg', '2024-08-02', 'Moderate', '2024-09-01', 'Stress reduction techniques advised'),
(26, 4, 'Hypothyroidism', 'Levothyroxine 50mcg daily', '2025-10-08', 'Mild', '2025-11-22', 'Patient tolerating medication well'),
(32, 17, 'Urinary Tract Infection', 'Nitrofurantoin 100mg, increased water intake', '2024-08-23', 'Mild', '2024-10-22', 'Dietary plan and chart provided'),
(39, 15, 'Coronary Artery Disease', 'Aspirin 75mg, Atorvastatin, cardiac rehab', '2024-09-27', 'Critical', '2024-12-26', 'Physiotherapy referral given'),
(30, 17, 'Chronic Kidney Disease', 'Dietary restriction, blood pressure management', '2025-06-29', 'Severe', '2025-07-06', 'Reassess in 4 weeks'),
(6, 14, 'Rheumatoid Arthritis', 'Methotrexate 10mg weekly, Folic acid', '2025-09-07', 'Moderate', '2025-09-21', 'Patient instructed on self-monitoring'),
(31, 17, 'Depression', 'Fluoxetine 20mg, psychotherapy sessions', '2024-03-09', 'Moderate', '2024-03-30', 'Imaging results reviewed with patient'),
(49, 13, 'Appendicitis', 'Surgical appendectomy performed successfully', '2025-08-18', 'Critical', '2025-09-17', 'Allergy to penicillin noted in record'),
(30, 11, 'Bronchitis', 'Azithromycin 500mg, steam inhalation', '2024-06-20', 'Mild', '2024-08-04', 'Reviewed with senior physician on duty'),
(8, 5, 'Anemia', 'Ferrous sulfate 325mg, dietary iron increase', '2024-08-23', 'Moderate', '2024-10-22', 'Wound healing satisfactorily'),
(28, 12, 'Sinusitis', 'Amoxicillin-Clavulanate, nasal saline irrigation', '2025-11-23', 'Mild', '2026-02-21', 'Patient reports significant improvement'),
(15, 16, 'Hyperthyroidism', 'Carbimazole 20mg, beta-blocker prescribed', '2025-08-10', 'Moderate', '2025-08-17', 'Medication dose adjusted after review'),
(35, 13, 'GERD', 'Omeprazole 20mg, dietary modifications advised', '2024-01-23', 'Mild', '2024-02-06', 'Sleep hygiene counseled'),
(40, 12, 'Dengue Fever', 'IV fluids, paracetamol, close monitoring', '2024-04-16', 'Severe', '2024-05-07', 'Weight management plan discussed'),
(13, 6, 'Psoriasis', 'Topical corticosteroids, UV phototherapy', '2025-12-23', 'Moderate', '2026-01-22', 'Smoking cessation strongly advised'),
(5, 20, 'Epilepsy', 'Phenytoin 300mg, seizure precautions given', '2024-12-12', 'Severe', '2025-01-26', 'Alcohol restriction recommended'),
(44, 14, 'Celiac Disease', 'Strict gluten-free diet, vitamin supplements', '2025-10-12', 'Moderate', '2025-12-11', 'Vaccination history updated'),
(50, 13, 'Obesity', 'Caloric restriction, structured exercise program', '2024-07-01', 'Moderate', '2024-09-29', 'Occupational therapy recommended'),
(17, 10, 'Atrial Fibrillation', 'Warfarin, rate control medications prescribed', '2024-03-07', 'Severe', '2024-03-14', 'Pain scale reported 4 out of 10'),
(36, 18, 'Lumbar Disc Herniation', 'Physical therapy, Diclofenac 75mg', '2025-04-22', 'Moderate', '2025-05-06', 'Patient ambulatory and stable'),
(32, 6, 'Chickenpox', 'Acyclovir 800mg, antihistamine cream applied', '2025-05-03', 'Mild', '2025-05-24', 'Discharge planned for next week'),
(34, 4, 'Malaria', 'Artemether-Lumefantrine 6-dose regimen', '2024-03-23', 'Severe', '2024-04-22', 'No adverse drug reactions observed'),
(50, 15, 'Cataract', 'Surgical phacoemulsification scheduled', '2025-03-14', 'Moderate', '2025-04-28', 'Repeat ECG scheduled next visit'),
(39, 14, 'Hypertension', 'Blood pressure monitoring and lifestyle modification', '2024-08-27', 'Mild', '2024-10-26', 'Patient responding well to treatment'),
(20, 2, 'Type 2 Diabetes', 'Metformin 500mg twice daily, dietary counseling', '2025-11-11', 'Moderate', '2026-02-09', 'Monitor blood glucose weekly'),
(6, 10, 'Asthma', 'Salbutamol inhaler and corticosteroid therapy', '2024-07-18', 'Moderate', '2024-07-25', 'Avoid trigger foods and stress'),
(5, 1, 'Pneumonia', 'Amoxicillin 875mg, rest and fluids', '2025-06-24', 'Severe', '2025-07-08', 'Referred to specialist for further evaluation'),
(41, 18, 'Migraine', 'Sumatriptan 50mg, rest in dark room', '2024-08-28', 'Mild', '2024-09-18', 'Follow-up labs ordered'),
(13, 16, 'Osteoarthritis', 'Ibuprofen 400mg, physiotherapy sessions', '2024-09-21', 'Moderate', '2024-10-21', 'Patient educated on medication adherence'),
(14, 5, 'Gastroenteritis', 'Oral rehydration salts, bland diet advised', '2025-06-26', 'Mild', '2025-08-10', 'Family history noted, increased monitoring'),
(40, 11, 'Anxiety Disorder', 'Cognitive behavioral therapy, Sertraline 50mg', '2025-09-09', 'Moderate', '2025-11-08', 'Stress reduction techniques advised'),
(30, 3, 'Hypothyroidism', 'Levothyroxine 50mcg daily', '2024-05-06', 'Mild', '2024-08-04', 'Patient tolerating medication well'),
(1, 2, 'Urinary Tract Infection', 'Nitrofurantoin 100mg, increased water intake', '2024-09-15', 'Mild', '2024-09-22', 'Dietary plan and chart provided'),
(2, 14, 'Coronary Artery Disease', 'Aspirin 75mg, Atorvastatin, cardiac rehab', '2024-09-12', 'Critical', '2024-09-26', 'Physiotherapy referral given'),
(23, 3, 'Chronic Kidney Disease', 'Dietary restriction, blood pressure management', '2024-09-09', 'Severe', '2024-09-30', 'Reassess in 4 weeks'),
(23, 15, 'Rheumatoid Arthritis', 'Methotrexate 10mg weekly, Folic acid', '2024-09-01', 'Moderate', '2024-10-01', 'Patient instructed on self-monitoring'),
(21, 5, 'Depression', 'Fluoxetine 20mg, psychotherapy sessions', '2024-04-05', 'Moderate', '2024-05-20', 'Imaging results reviewed with patient'),
(41, 18, 'Appendicitis', 'Surgical appendectomy performed successfully', '2024-09-02', 'Critical', '2024-11-01', 'Allergy to penicillin noted in record'),
(33, 6, 'Bronchitis', 'Azithromycin 500mg, steam inhalation', '2024-01-08', 'Mild', '2024-04-07', 'Reviewed with senior physician on duty'),
(21, 2, 'Anemia', 'Ferrous sulfate 325mg, dietary iron increase', '2024-05-29', 'Moderate', '2024-06-05', 'Wound healing satisfactorily'),
(42, 8, 'Sinusitis', 'Amoxicillin-Clavulanate, nasal saline irrigation', '2025-12-30', 'Mild', '2026-01-13', 'Patient reports significant improvement'),
(50, 9, 'Hyperthyroidism', 'Carbimazole 20mg, beta-blocker prescribed', '2025-12-27', 'Moderate', '2026-01-17', 'Medication dose adjusted after review'),
(11, 10, 'GERD', 'Omeprazole 20mg, dietary modifications advised', '2024-05-08', 'Mild', '2024-06-07', 'Sleep hygiene counseled'),
(14, 2, 'Dengue Fever', 'IV fluids, paracetamol, close monitoring', '2025-11-16', 'Severe', '2025-12-31', 'Weight management plan discussed'),
(47, 16, 'Psoriasis', 'Topical corticosteroids, UV phototherapy', '2025-11-10', 'Moderate', '2026-01-09', 'Smoking cessation strongly advised'),
(7, 19, 'Epilepsy', 'Phenytoin 300mg, seizure precautions given', '2025-08-04', 'Severe', '2025-11-02', 'Alcohol restriction recommended'),
(30, 16, 'Celiac Disease', 'Strict gluten-free diet, vitamin supplements', '2025-04-21', 'Moderate', '2025-04-28', 'Vaccination history updated'),
(19, 17, 'Obesity', 'Caloric restriction, structured exercise program', '2024-01-31', 'Moderate', '2024-02-14', 'Occupational therapy recommended'),
(24, 18, 'Atrial Fibrillation', 'Warfarin, rate control medications prescribed', '2024-07-30', 'Severe', '2024-08-20', 'Pain scale reported 4 out of 10'),
(49, 1, 'Lumbar Disc Herniation', 'Physical therapy, Diclofenac 75mg', '2025-11-25', 'Moderate', '2025-12-25', 'Patient ambulatory and stable'),
(16, 15, 'Chickenpox', 'Acyclovir 800mg, antihistamine cream applied', '2025-05-23', 'Mild', '2025-07-07', 'Discharge planned for next week'),
(2, 20, 'Malaria', 'Artemether-Lumefantrine 6-dose regimen', '2024-04-17', 'Severe', '2024-06-16', 'No adverse drug reactions observed'),
(38, 16, 'Cataract', 'Surgical phacoemulsification scheduled', '2025-11-07', 'Moderate', '2026-02-05', 'Repeat ECG scheduled next visit'),
(4, 1, 'Hypertension', 'Blood pressure monitoring and lifestyle modification', '2025-11-02', 'Mild', '2025-11-09', 'Patient responding well to treatment'),
(7, 20, 'Type 2 Diabetes', 'Metformin 500mg twice daily, dietary counseling', '2024-08-08', 'Moderate', '2024-08-22', 'Monitor blood glucose weekly'),
(1, 17, 'Asthma', 'Salbutamol inhaler and corticosteroid therapy', '2025-07-23', 'Moderate', '2025-08-13', 'Avoid trigger foods and stress'),
(14, 18, 'Pneumonia', 'Amoxicillin 875mg, rest and fluids', '2024-04-20', 'Severe', '2024-05-20', 'Referred to specialist for further evaluation'),
(3, 16, 'Migraine', 'Sumatriptan 50mg, rest in dark room', '2025-05-02', 'Mild', '2025-06-16', 'Follow-up labs ordered'),
(19, 9, 'Osteoarthritis', 'Ibuprofen 400mg, physiotherapy sessions', '2025-07-01', 'Moderate', '2025-08-30', 'Patient educated on medication adherence'),
(43, 6, 'Gastroenteritis', 'Oral rehydration salts, bland diet advised', '2024-02-26', 'Mild', '2024-05-26', 'Family history noted, increased monitoring'),
(47, 15, 'Anxiety Disorder', 'Cognitive behavioral therapy, Sertraline 50mg', '2025-08-31', 'Moderate', '2025-09-07', 'Stress reduction techniques advised'),
(42, 6, 'Hypothyroidism', 'Levothyroxine 50mcg daily', '2025-04-13', 'Mild', '2025-04-27', 'Patient tolerating medication well'),
(42, 2, 'Urinary Tract Infection', 'Nitrofurantoin 100mg, increased water intake', '2024-08-11', 'Mild', '2024-09-01', 'Dietary plan and chart provided');

select * from Treatments;

INSERT INTO Prescriptions (treatment_id, medicine_name, dosage, duration, frequency, instructions) VALUES
(212, 'Paracetamol', '100mg', '5 days', 'Thrice a day', 'At bedtime'),
(87, 'Amoxicillin', '650mg', '5 days', 'Twice a day', 'After food'),
(129, 'Paracetamol', '250mg', '5 days', 'Thrice a day', 'At bedtime'),
(183, 'Aspirin', '650mg', '7 days', 'Thrice a day', 'At bedtime'),
(2, 'Aspirin', '500mg', '10 days', 'Thrice a day', 'After food'),
(160, 'Cetirizine', '500mg', '3 days', 'Twice a day', 'With water'),
(76, 'Cetirizine', '100mg', '10 days', 'Thrice a day', 'At bedtime'),
(160, 'Cetirizine', '100mg', '3 days', 'Twice a day', 'After food'),
(77, 'Ibuprofen', '250mg', '7 days', 'Thrice a day', 'With water'),
(81, 'Aspirin', '500mg', '5 days', 'Twice a day', 'Before food'),
(113, 'Metformin', '100mg', '7 days', 'Twice a day', 'With water'),
(71, 'Paracetamol', '100mg', '3 days', 'Twice a day', 'At bedtime'),
(76, 'Cetirizine', '650mg', '7 days', 'Twice a day', 'With water'),
(9, 'Ibuprofen', '500mg', '5 days', 'Twice a day', 'With water'),
(82, 'Aspirin', '500mg', '3 days', 'Thrice a day', 'After food'),
(217, 'Aspirin', '100mg', '5 days', 'Once a day', 'After food'),
(210, 'Metformin', '250mg', '10 days', 'Twice a day', 'After food'),
(217, 'Metformin', '650mg', '5 days', 'Once a day', 'At bedtime'),
(117, 'Amoxicillin', '650mg', '10 days', 'Thrice a day', 'Before food'),
(195, 'Ibuprofen', '100mg', '7 days', 'Once a day', 'After food'),
(129, 'Metformin', '100mg', '3 days', 'Once a day', 'With water'),
(215, 'Cetirizine', '500mg', '7 days', 'Once a day', 'With water'),
(135, 'Ibuprofen', '650mg', '5 days', 'Twice a day', 'With water'),
(119, 'Ibuprofen', '250mg', '7 days', 'Thrice a day', 'Before food'),
(205, 'Aspirin', '500mg', '10 days', 'Twice a day', 'With water'),
(137, 'Aspirin', '100mg', '10 days', 'Once a day', 'After food'),
(185, 'Ibuprofen', '650mg', '3 days', 'Once a day', 'After food'),
(55, 'Metformin', '100mg', '10 days', 'Twice a day', 'At bedtime'),
(87, 'Metformin', '100mg', '7 days', 'Once a day', 'Before food'),
(173, 'Metformin', '650mg', '3 days', 'Thrice a day', 'At bedtime'),
(168, 'Paracetamol', '100mg', '10 days', 'Thrice a day', 'At bedtime'),
(41, 'Cetirizine', '500mg', '7 days', 'Thrice a day', 'With water'),
(135, 'Paracetamol', '650mg', '5 days', 'Thrice a day', 'After food'),
(136, 'Ibuprofen', '250mg', '10 days', 'Once a day', 'At bedtime'),
(114, 'Metformin', '650mg', '10 days', 'Twice a day', 'With water'),
(156, 'Paracetamol', '100mg', '5 days', 'Once a day', 'Before food'),
(48, 'Amoxicillin', '500mg', '5 days', 'Once a day', 'Before food'),
(39, 'Metformin', '650mg', '7 days', 'Thrice a day', 'At bedtime'),
(59, 'Metformin', '250mg', '10 days', 'Thrice a day', 'At bedtime'),
(83, 'Aspirin', '250mg', '7 days', 'Thrice a day', 'Before food'),
(91, 'Aspirin', '650mg', '10 days', 'Thrice a day', 'With water'),
(34, 'Metformin', '250mg', '10 days', 'Once a day', 'With water'),
(102, 'Paracetamol', '100mg', '3 days', 'Twice a day', 'Before food'),
(90, 'Aspirin', '650mg', '7 days', 'Twice a day', 'Before food'),
(42, 'Metformin', '500mg', '5 days', 'Thrice a day', 'After food'),
(192, 'Cetirizine', '500mg', '10 days', 'Twice a day', 'At bedtime'),
(220, 'Aspirin', '250mg', '7 days', 'Twice a day', 'At bedtime'),
(178, 'Metformin', '100mg', '10 days', 'Thrice a day', 'Before food'),
(143, 'Cetirizine', '500mg', '5 days', 'Twice a day', 'Before food'),
(83, 'Paracetamol', '650mg', '3 days', 'Once a day', 'At bedtime'),
(182, 'Ibuprofen', '500mg', '5 days', 'Once a day', 'Before food'),
(87, 'Cetirizine', '100mg', '7 days', 'Thrice a day', 'At bedtime'),
(184, 'Metformin', '500mg', '7 days', 'Twice a day', 'After food'),
(160, 'Cetirizine', '250mg', '7 days', 'Thrice a day', 'After food'),
(208, 'Amoxicillin', '500mg', '3 days', 'Twice a day', 'With water'),
(21, 'Cetirizine', '250mg', '5 days', 'Once a day', 'With water'),
(131, 'Aspirin', '650mg', '10 days', 'Once a day', 'Before food'),
(66, 'Amoxicillin', '500mg', '3 days', 'Thrice a day', 'With water'),
(188, 'Aspirin', '650mg', '5 days', 'Once a day', 'With water'),
(68, 'Paracetamol', '500mg', '7 days', 'Twice a day', 'With water'),
(65, 'Aspirin', '100mg', '7 days', 'Once a day', 'Before food'),
(56, 'Amoxicillin', '100mg', '7 days', 'Twice a day', 'Before food'),
(84, 'Paracetamol', '500mg', '5 days', 'Once a day', 'Before food'),
(104, 'Cetirizine', '500mg', '7 days', 'Thrice a day', 'At bedtime'),
(35, 'Paracetamol', '650mg', '5 days', 'Once a day', 'At bedtime'),
(150, 'Aspirin', '100mg', '10 days', 'Thrice a day', 'With water'),
(112, 'Cetirizine', '650mg', '5 days', 'Thrice a day', 'At bedtime'),
(36, 'Amoxicillin', '250mg', '7 days', 'Twice a day', 'After food'),
(114, 'Ibuprofen', '100mg', '3 days', 'Once a day', 'With water'),
(198, 'Paracetamol', '100mg', '5 days', 'Once a day', 'Before food'),
(132, 'Cetirizine', '500mg', '5 days', 'Thrice a day', 'With water'),
(73, 'Cetirizine', '250mg', '3 days', 'Once a day', 'Before food'),
(124, 'Amoxicillin', '500mg', '7 days', 'Once a day', 'Before food'),
(32, 'Amoxicillin', '500mg', '5 days', 'Twice a day', 'Before food'),
(183, 'Cetirizine', '500mg', '10 days', 'Twice a day', 'Before food'),
(98, 'Metformin', '100mg', '5 days', 'Twice a day', 'With water'),
(91, 'Cetirizine', '250mg', '3 days', 'Thrice a day', 'Before food'),
(206, 'Amoxicillin', '650mg', '7 days', 'Thrice a day', 'With water'),
(31, 'Paracetamol', '500mg', '5 days', 'Once a day', 'After food'),
(156, 'Amoxicillin', '250mg', '3 days', 'Thrice a day', 'Before food'),
(74, 'Paracetamol', '100mg', '5 days', 'Once a day', 'After food'),
(215, 'Cetirizine', '650mg', '7 days', 'Twice a day', 'Before food'),
(184, 'Amoxicillin', '650mg', '7 days', 'Once a day', 'Before food'),
(142, 'Amoxicillin', '250mg', '5 days', 'Once a day', 'After food'),
(174, 'Amoxicillin', '650mg', '10 days', 'Thrice a day', 'Before food'),
(55, 'Aspirin', '100mg', '3 days', 'Thrice a day', 'At bedtime'),
(8, 'Ibuprofen', '250mg', '10 days', 'Thrice a day', 'With water'),
(128, 'Amoxicillin', '100mg', '7 days', 'Once a day', 'Before food'),
(204, 'Ibuprofen', '500mg', '3 days', 'Once a day', 'Before food'),
(178, 'Ibuprofen', '250mg', '10 days', 'Twice a day', 'Before food'),
(124, 'Amoxicillin', '650mg', '10 days', 'Thrice a day', 'After food'),
(14, 'Ibuprofen', '250mg', '3 days', 'Once a day', 'Before food'),
(57, 'Paracetamol', '500mg', '10 days', 'Once a day', 'With water'),
(160, 'Metformin', '650mg', '10 days', 'Twice a day', 'With water'),
(192, 'Cetirizine', '100mg', '5 days', 'Once a day', 'After food'),
(16, 'Cetirizine', '100mg', '5 days', 'Twice a day', 'After food'),
(120, 'Ibuprofen', '650mg', '10 days', 'Once a day', 'After food'),
(62, 'Amoxicillin', '500mg', '5 days', 'Once a day', 'With water'),
(126, 'Amoxicillin', '100mg', '10 days', 'Once a day', 'After food'),
(3, 'Cetirizine', '250mg', '10 days', 'Thrice a day', 'With water'),
(54, 'Ibuprofen', '250mg', '10 days', 'Once a day', 'With water'),
(122, 'Ibuprofen', '650mg', '3 days', 'Once a day', 'At bedtime'),
(136, 'Amoxicillin', '650mg', '3 days', 'Twice a day', 'After food'),
(131, 'Amoxicillin', '650mg', '5 days', 'Twice a day', 'After food'),
(135, 'Paracetamol', '500mg', '5 days', 'Twice a day', 'After food'),
(49, 'Cetirizine', '100mg', '3 days', 'Twice a day', 'Before food'),
(11, 'Ibuprofen', '100mg', '7 days', 'Once a day', 'With water'),
(56, 'Paracetamol', '100mg', '10 days', 'Thrice a day', 'With water'),
(28, 'Paracetamol', '500mg', '3 days', 'Once a day', 'With water'),
(112, 'Aspirin', '650mg', '3 days', 'Thrice a day', 'After food'),
(184, 'Aspirin', '650mg', '3 days', 'Once a day', 'After food'),
(147, 'Aspirin', '500mg', '3 days', 'Once a day', 'Before food'),
(205, 'Amoxicillin', '250mg', '3 days', 'Twice a day', 'At bedtime'),
(196, 'Paracetamol', '650mg', '10 days', 'Once a day', 'After food'),
(156, 'Metformin', '250mg', '3 days', 'Thrice a day', 'At bedtime'),
(207, 'Aspirin', '650mg', '5 days', 'Thrice a day', 'With water'),
(58, 'Ibuprofen', '500mg', '5 days', 'Twice a day', 'At bedtime'),
(52, 'Ibuprofen', '650mg', '5 days', 'Twice a day', 'At bedtime'),
(97, 'Cetirizine', '500mg', '5 days', 'Once a day', 'After food'),
(48, 'Ibuprofen', '250mg', '10 days', 'Once a day', 'Before food'),
(31, 'Ibuprofen', '650mg', '7 days', 'Once a day', 'With water'),
(16, 'Amoxicillin', '250mg', '5 days', 'Once a day', 'At bedtime'),
(179, 'Cetirizine', '650mg', '7 days', 'Thrice a day', 'After food'),
(128, 'Paracetamol', '650mg', '10 days', 'Once a day', 'At bedtime'),
(126, 'Ibuprofen', '100mg', '10 days', 'Thrice a day', 'Before food'),
(121, 'Metformin', '650mg', '5 days', 'Thrice a day', 'At bedtime'),
(63, 'Ibuprofen', '100mg', '5 days', 'Twice a day', 'After food'),
(60, 'Ibuprofen', '100mg', '3 days', 'Once a day', 'At bedtime'),
(210, 'Aspirin', '100mg', '3 days', 'Once a day', 'Before food'),
(96, 'Amoxicillin', '650mg', '3 days', 'Twice a day', 'Before food'),
(205, 'Paracetamol', '250mg', '3 days', 'Once a day', 'Before food'),
(175, 'Amoxicillin', '500mg', '10 days', 'Once a day', 'At bedtime'),
(129, 'Paracetamol', '650mg', '3 days', 'Once a day', 'With water'),
(89, 'Metformin', '100mg', '5 days', 'Once a day', 'After food'),
(213, 'Cetirizine', '250mg', '3 days', 'Thrice a day', 'At bedtime'),
(20, 'Ibuprofen', '500mg', '3 days', 'Once a day', 'Before food'),
(113, 'Ibuprofen', '250mg', '5 days', 'Twice a day', 'With water'),
(214, 'Paracetamol', '100mg', '5 days', 'Thrice a day', 'Before food'),
(46, 'Metformin', '500mg', '10 days', 'Twice a day', 'At bedtime'),
(108, 'Cetirizine', '500mg', '7 days', 'Once a day', 'Before food'),
(187, 'Ibuprofen', '500mg', '5 days', 'Twice a day', 'Before food'),
(84, 'Paracetamol', '250mg', '7 days', 'Thrice a day', 'Before food'),
(144, 'Aspirin', '650mg', '5 days', 'Twice a day', 'At bedtime'),
(52, 'Amoxicillin', '500mg', '10 days', 'Once a day', 'Before food'),
(217, 'Aspirin', '500mg', '10 days', 'Thrice a day', 'After food'),
(69, 'Amoxicillin', '650mg', '7 days', 'Twice a day', 'After food'),
(147, 'Aspirin', '650mg', '3 days', 'Once a day', 'With water'),
(82, 'Aspirin', '650mg', '3 days', 'Thrice a day', 'After food'),
(53, 'Aspirin', '100mg', '5 days', 'Thrice a day', 'Before food'),
(53, 'Paracetamol', '250mg', '3 days', 'Twice a day', 'At bedtime'),
(155, 'Amoxicillin', '100mg', '10 days', 'Thrice a day', 'At bedtime'),
(199, 'Paracetamol', '650mg', '7 days', 'Twice a day', 'With water'),
(5, 'Paracetamol', '650mg', '3 days', 'Twice a day', 'After food'),
(56, 'Aspirin', '650mg', '10 days', 'Once a day', 'Before food'),
(38, 'Cetirizine', '250mg', '5 days', 'Once a day', 'At bedtime'),
(127, 'Ibuprofen', '100mg', '3 days', 'Once a day', 'After food'),
(136, 'Amoxicillin', '650mg', '5 days', 'Once a day', 'At bedtime'),
(200, 'Metformin', '650mg', '7 days', 'Thrice a day', 'At bedtime'),
(213, 'Paracetamol', '500mg', '7 days', 'Thrice a day', 'Before food'),
(31, 'Cetirizine', '650mg', '10 days', 'Once a day', 'With water'),
(66, 'Amoxicillin', '250mg', '3 days', 'Once a day', 'With water'),
(65, 'Cetirizine', '250mg', '10 days', 'Thrice a day', 'After food'),
(128, 'Metformin', '100mg', '3 days', 'Thrice a day', 'After food'),
(12, 'Amoxicillin', '650mg', '3 days', 'Once a day', 'Before food'),
(214, 'Ibuprofen', '650mg', '10 days', 'Twice a day', 'After food'),
(32, 'Amoxicillin', '500mg', '3 days', 'Twice a day', 'Before food'),
(132, 'Amoxicillin', '250mg', '10 days', 'Once a day', 'After food'),
(182, 'Metformin', '250mg', '3 days', 'Once a day', 'Before food'),
(89, 'Aspirin', '650mg', '7 days', 'Twice a day', 'At bedtime'),
(55, 'Cetirizine', '500mg', '5 days', 'Thrice a day', 'With water'),
(39, 'Cetirizine', '250mg', '10 days', 'Thrice a day', 'With water'),
(146, 'Paracetamol', '650mg', '3 days', 'Thrice a day', 'After food'),
(196, 'Metformin', '650mg', '3 days', 'Once a day', 'After food'),
(6, 'Aspirin', '250mg', '7 days', 'Thrice a day', 'After food'),
(56, 'Paracetamol', '100mg', '5 days', 'Thrice a day', 'At bedtime'),
(132, 'Aspirin', '100mg', '10 days', 'Twice a day', 'With water'),
(13, 'Cetirizine', '250mg', '10 days', 'Twice a day', 'Before food'),
(61, 'Aspirin', '100mg', '3 days', 'Thrice a day', 'After food'),
(69, 'Aspirin', '650mg', '5 days', 'Once a day', 'Before food'),
(57, 'Amoxicillin', '500mg', '3 days', 'Twice a day', 'Before food'),
(85, 'Amoxicillin', '250mg', '3 days', 'Once a day', 'With water'),
(57, 'Ibuprofen', '100mg', '3 days', 'Twice a day', 'Before food'),
(24, 'Amoxicillin', '100mg', '5 days', 'Twice a day', 'After food'),
(151, 'Paracetamol', '650mg', '7 days', 'Thrice a day', 'At bedtime'),
(42, 'Aspirin', '650mg', '3 days', 'Thrice a day', 'Before food'),
(82, 'Aspirin', '500mg', '3 days', 'Thrice a day', 'At bedtime'),
(195, 'Paracetamol', '650mg', '5 days', 'Twice a day', 'At bedtime'),
(145, 'Aspirin', '100mg', '7 days', 'Twice a day', 'At bedtime'),
(17, 'Cetirizine', '100mg', '5 days', 'Once a day', 'After food'),
(208, 'Aspirin', '100mg', '10 days', 'Thrice a day', 'With water'),
(127, 'Ibuprofen', '100mg', '10 days', 'Twice a day', 'Before food'),
(160, 'Amoxicillin', '250mg', '7 days', 'Thrice a day', 'Before food'),
(193, 'Metformin', '100mg', '5 days', 'Twice a day', 'Before food'),
(4, 'Metformin', '250mg', '3 days', 'Thrice a day', 'After food'),
(51, 'Amoxicillin', '100mg', '7 days', 'Once a day', 'After food'),
(31, 'Paracetamol', '650mg', '10 days', 'Once a day', 'At bedtime'),
(49, 'Ibuprofen', '650mg', '5 days', 'Twice a day', 'After food'),
(111, 'Amoxicillin', '650mg', '5 days', 'Once a day', 'At bedtime'),
(194, 'Paracetamol', '250mg', '10 days', 'Once a day', 'With water'),
(205, 'Ibuprofen', '650mg', '3 days', 'Once a day', 'Before food'),
(17, 'Paracetamol', '250mg', '10 days', 'Twice a day', 'At bedtime'),
(201, 'Metformin', '250mg', '3 days', 'Thrice a day', 'After food'),
(130, 'Amoxicillin', '250mg', '3 days', 'Twice a day', 'At bedtime'),
(199, 'Metformin', '500mg', '10 days', 'Twice a day', 'With water'),
(93, 'Ibuprofen', '250mg', '5 days', 'Thrice a day', 'With water'),
(129, 'Aspirin', '650mg', '7 days', 'Once a day', 'Before food'),
(46, 'Ibuprofen', '500mg', '10 days', 'Thrice a day', 'At bedtime'),
(207, 'Aspirin', '100mg', '3 days', 'Twice a day', 'Before food'),
(168, 'Paracetamol', '650mg', '3 days', 'Once a day', 'At bedtime'),
(109, 'Paracetamol', '650mg', '5 days', 'Thrice a day', 'With water'),
(141, 'Metformin', '500mg', '5 days', 'Thrice a day', 'With water'),
(72, 'Aspirin', '250mg', '10 days', 'Twice a day', 'After food'),
(196, 'Amoxicillin', '250mg', '3 days', 'Thrice a day', 'At bedtime'),
(195, 'Amoxicillin', '500mg', '5 days', 'Twice a day', 'Before food'),
(53, 'Amoxicillin', '650mg', '7 days', 'Thrice a day', 'After food'),
(115, 'Cetirizine', '500mg', '5 days', 'Once a day', 'Before food'),
(204, 'Aspirin', '100mg', '5 days', 'Twice a day', 'Before food'),
(30, 'Cetirizine', '250mg', '7 days', 'Twice a day', 'At bedtime'),
(124, 'Amoxicillin', '250mg', '7 days', 'Twice a day', 'Before food'),
(198, 'Aspirin', '650mg', '10 days', 'Once a day', 'Before food'),
(200, 'Metformin', '100mg', '7 days', 'Twice a day', 'Before food'),
(5, 'Ibuprofen', '500mg', '5 days', 'Thrice a day', 'After food'),
(109, 'Ibuprofen', '650mg', '7 days', 'Once a day', 'At bedtime'),
(7, 'Amoxicillin', '100mg', '7 days', 'Once a day', 'After food'),
(191, 'Paracetamol', '650mg', '7 days', 'Once a day', 'Before food'),
(62, 'Cetirizine', '650mg', '3 days', 'Twice a day', 'At bedtime'),
(79, 'Aspirin', '650mg', '5 days', 'Thrice a day', 'After food'),
(80, 'Paracetamol', '250mg', '7 days', 'Once a day', 'After food'),
(194, 'Paracetamol', '500mg', '3 days', 'Once a day', 'Before food'),
(209, 'Ibuprofen', '650mg', '3 days', 'Once a day', 'At bedtime'),
(6, 'Ibuprofen', '650mg', '5 days', 'Once a day', 'After food'),
(98, 'Amoxicillin', '650mg', '5 days', 'Thrice a day', 'Before food'),
(209, 'Metformin', '650mg', '10 days', 'Twice a day', 'Before food'),
(193, 'Paracetamol', '250mg', '5 days', 'Once a day', 'At bedtime'),
(204, 'Paracetamol', '100mg', '5 days', 'Once a day', 'Before food'),
(195, 'Metformin', '500mg', '3 days', 'Once a day', 'Before food'),
(122, 'Amoxicillin', '650mg', '7 days', 'Thrice a day', 'At bedtime'),
(170, 'Amoxicillin', '650mg', '3 days', 'Thrice a day', 'At bedtime'),
(35, 'Amoxicillin', '650mg', '7 days', 'Once a day', 'With water'),
(12, 'Aspirin', '250mg', '10 days', 'Once a day', 'At bedtime'),
(86, 'Ibuprofen', '100mg', '7 days', 'Thrice a day', 'After food'),
(104, 'Metformin', '500mg', '5 days', 'Thrice a day', 'Before food'),
(27, 'Paracetamol', '250mg', '3 days', 'Thrice a day', 'After food'),
(40, 'Cetirizine', '100mg', '3 days', 'Thrice a day', 'At bedtime'),
(170, 'Ibuprofen', '500mg', '3 days', 'Twice a day', 'Before food'),
(83, 'Cetirizine', '500mg', '5 days', 'Thrice a day', 'With water'),
(149, 'Paracetamol', '100mg', '3 days', 'Twice a day', 'With water'),
(89, 'Cetirizine', '100mg', '7 days', 'Once a day', 'Before food'),
(147, 'Metformin', '100mg', '10 days', 'Thrice a day', 'Before food'),
(57, 'Cetirizine', '250mg', '3 days', 'Once a day', 'After food'),
(37, 'Amoxicillin', '250mg', '10 days', 'Twice a day', 'After food'),
(100, 'Aspirin', '250mg', '3 days', 'Thrice a day', 'Before food'),
(177, 'Amoxicillin', '100mg', '7 days', 'Twice a day', 'At bedtime'),
(33, 'Cetirizine', '250mg', '10 days', 'Twice a day', 'Before food'),
(172, 'Amoxicillin', '250mg', '3 days', 'Once a day', 'At bedtime'),
(36, 'Aspirin', '500mg', '7 days', 'Twice a day', 'After food'),
(66, 'Aspirin', '100mg', '5 days', 'Once a day', 'At bedtime'),
(90, 'Paracetamol', '100mg', '7 days', 'Thrice a day', 'Before food'),
(76, 'Ibuprofen', '650mg', '5 days', 'Twice a day', 'At bedtime'),
(136, 'Amoxicillin', '650mg', '10 days', 'Thrice a day', 'With water'),
(118, 'Aspirin', '250mg', '10 days', 'Thrice a day', 'At bedtime'),
(193, 'Amoxicillin', '250mg', '3 days', 'Thrice a day', 'At bedtime'),
(107, 'Paracetamol', '500mg', '5 days', 'Twice a day', 'After food'),
(208, 'Metformin', '250mg', '3 days', 'Thrice a day', 'With water'),
(189, 'Paracetamol', '100mg', '3 days', 'Twice a day', 'With water'),
(207, 'Ibuprofen', '100mg', '7 days', 'Once a day', 'After food'),
(20, 'Cetirizine', '250mg', '10 days', 'Thrice a day', 'After food'),
(66, 'Amoxicillin', '500mg', '3 days', 'Once a day', 'At bedtime'),
(139, 'Paracetamol', '100mg', '3 days', 'Once a day', 'At bedtime'),
(104, 'Amoxicillin', '100mg', '10 days', 'Thrice a day', 'Before food'),
(65, 'Aspirin', '100mg', '7 days', 'Thrice a day', 'At bedtime'),
(18, 'Paracetamol', '500mg', '3 days', 'Once a day', 'Before food'),
(8, 'Amoxicillin', '500mg', '7 days', 'Thrice a day', 'At bedtime'),
(143, 'Aspirin', '650mg', '10 days', 'Thrice a day', 'Before food'),
(83, 'Paracetamol', '100mg', '10 days', 'Twice a day', 'At bedtime'),
(135, 'Cetirizine', '250mg', '3 days', 'Once a day', 'After food'),
(175, 'Aspirin', '100mg', '5 days', 'Twice a day', 'With water'),
(165, 'Paracetamol', '250mg', '3 days', 'Once a day', 'With water'),
(21, 'Aspirin', '100mg', '5 days', 'Once a day', 'At bedtime'),
(88, 'Metformin', '250mg', '7 days', 'Thrice a day', 'With water'),
(50, 'Metformin', '650mg', '7 days', 'Once a day', 'At bedtime'),
(49, 'Ibuprofen', '100mg', '7 days', 'Twice a day', 'After food'),
(73, 'Paracetamol', '100mg', '10 days', 'Twice a day', 'With water'),
(53, 'Metformin', '650mg', '7 days', 'Thrice a day', 'With water'),
(10, 'Aspirin', '650mg', '5 days', 'Twice a day', 'At bedtime'),
(65, 'Cetirizine', '100mg', '10 days', 'Once a day', 'After food'),
(189, 'Metformin', '500mg', '10 days', 'Twice a day', 'At bedtime'),
(39, 'Paracetamol', '250mg', '7 days', 'Once a day', 'With water'),
(44, 'Metformin', '650mg', '3 days', 'Once a day', 'Before food'),
(180, 'Metformin', '650mg', '10 days', 'Twice a day', 'Before food'),
(132, 'Cetirizine', '500mg', '3 days', 'Twice a day', 'After food'),
(129, 'Ibuprofen', '250mg', '3 days', 'Twice a day', 'Before food'),
(190, 'Cetirizine', '500mg', '5 days', 'Once a day', 'After food'),
(26, 'Metformin', '100mg', '3 days', 'Thrice a day', 'After food'),
(168, 'Metformin', '500mg', '10 days', 'Once a day', 'Before food'),
(55, 'Ibuprofen', '250mg', '3 days', 'Once a day', 'After food'),
(168, 'Cetirizine', '250mg', '5 days', 'Thrice a day', 'At bedtime'),
(94, 'Cetirizine', '500mg', '7 days', 'Once a day', 'With water'),
(190, 'Metformin', '250mg', '7 days', 'Twice a day', 'After food'),
(100, 'Ibuprofen', '650mg', '5 days', 'Twice a day', 'With water');

select * from Prescriptions;

INSERT INTO Lab_Tests (patient_id, doctor_id, test_name, test_date, test_status, lab_technician)
VALUES
(23,  3,  'Blood Test', '2025-05-01', 'Completed', 'Tech A'),
(87,  7,  'X-Ray',      '2025-05-02', 'Pending',   'Tech B'),
(112, 1,  'MRI',        '2025-05-02', 'Completed', 'Tech C'),
(45,  9,  'CT Scan',    '2025-05-03', 'Cancelled', 'Tech A'),
(9,   5,  'Urine Test', '2025-05-03', 'Completed', 'Tech B'),
(134, 2,  'Blood Test', '2025-05-04', 'Pending',   'Tech C'),
(67,  8,  'X-Ray',      '2025-05-04', 'Completed', 'Tech A'),
(101, 4,  'MRI',        '2025-05-05', 'Completed', 'Tech B'),
(38,  6,  'CT Scan',    '2025-05-05', 'Pending',   'Tech C'),
(150, 10, 'Urine Test', '2025-05-06', 'Completed', 'Tech A'),
(72,  1,  'Blood Test', '2025-05-06', 'Cancelled', 'Tech B'),
(19,  3,  'X-Ray',      '2025-05-07', 'Completed', 'Tech C'),
(88,  7,  'MRI',        '2025-05-07', 'Pending',   'Tech A'),
(126, 5,  'CT Scan',    '2025-05-08', 'Completed', 'Tech B'),
(54,  9,  'Urine Test', '2025-05-08', 'Completed', 'Tech C'),
(33,  2,  'Blood Test', '2025-05-09', 'Cancelled', 'Tech A'),
(99,  6,  'X-Ray',      '2025-05-09', 'Completed', 'Tech B'),
(143, 4,  'MRI',        '2025-05-10', 'Pending',   'Tech C'),
(11,  8,  'CT Scan',    '2025-05-10', 'Completed', 'Tech A'),
(76,  10, 'Urine Test', '2025-05-11', 'Completed', 'Tech B'),
(49,  1,  'Blood Test', '2025-05-11', 'Pending',   'Tech C'),
(118, 3,  'X-Ray',      '2025-05-12', 'Completed', 'Tech A'),
(62,  7,  'MRI',        '2025-05-12', 'Cancelled', 'Tech B'),
(7,   5,  'CT Scan',    '2025-05-13', 'Completed', 'Tech C'),
(135, 9,  'Urine Test', '2025-05-13', 'Pending',   'Tech A'),
(25,  2,  'Blood Test', '2025-05-14', 'Completed', 'Tech B'),
(93,  6,  'X-Ray',      '2025-05-14', 'Completed', 'Tech C'),
(57,  4,  'MRI',        '2025-05-15', 'Cancelled', 'Tech A'),
(140, 8,  'CT Scan',    '2025-05-15', 'Completed', 'Tech B'),
(16,  10, 'Urine Test', '2025-05-16', 'Pending',   'Tech C'),
(84,  1,  'Blood Test', '2025-05-16', 'Completed', 'Tech A'),
(108, 3,  'X-Ray',      '2025-05-17', 'Completed', 'Tech B'),
(41,  7,  'MRI',        '2025-05-17', 'Pending',   'Tech C'),
(122, 5,  'CT Scan',    '2025-05-18', 'Completed', 'Tech A'),
(3,   9,  'Urine Test', '2025-05-18', 'Cancelled', 'Tech B'),
(69,  2,  'Blood Test', '2025-05-19', 'Completed', 'Tech C'),
(147, 6,  'X-Ray',      '2025-05-19', 'Pending',   'Tech A'),
(28,  4,  'MRI',        '2025-05-20', 'Completed', 'Tech B'),
(95,  8,  'CT Scan',    '2025-05-20', 'Completed', 'Tech C'),
(52,  10, 'Urine Test', '2025-05-01', 'Cancelled', 'Tech A'),
(131, 1,  'Blood Test', '2025-05-02', 'Completed', 'Tech B'),
(14,  3,  'X-Ray',      '2025-05-03', 'Pending',   'Tech C'),
(78,  7,  'MRI',        '2025-05-04', 'Completed', 'Tech A'),
(106, 5,  'CT Scan',    '2025-05-05', 'Completed', 'Tech B'),
(37,  9,  'Urine Test', '2025-05-06', 'Pending',   'Tech C'),
(115, 2,  'Blood Test', '2025-05-07', 'Cancelled', 'Tech A'),
(60,  6,  'X-Ray',      '2025-05-08', 'Completed', 'Tech B'),
(22,  4,  'MRI',        '2025-05-09', 'Completed', 'Tech C'),
(89,  8,  'CT Scan',    '2025-05-10', 'Pending',   'Tech A'),
(144, 10, 'Urine Test', '2025-05-11', 'Completed', 'Tech B'),
(31,  1,  'Blood Test', '2025-05-12', 'Completed', 'Tech C'),
(73,  3,  'X-Ray',      '2025-05-13', 'Cancelled', 'Tech A'),
(117, 7,  'MRI',        '2025-05-14', 'Completed', 'Tech B'),
(46,  5,  'CT Scan',    '2025-05-15', 'Pending',   'Tech C'),
(102, 9,  'Urine Test', '2025-05-16', 'Completed', 'Tech A'),
(8,   2,  'Blood Test', '2025-05-17', 'Completed', 'Tech B'),
(138, 6,  'X-Ray',      '2025-05-18', 'Cancelled', 'Tech C'),
(63,  4,  'MRI',        '2025-05-19', 'Completed', 'Tech A'),
(29,  8,  'CT Scan',    '2025-05-20', 'Pending',   'Tech B'),
(96,  10, 'Urine Test', '2025-05-01', 'Completed', 'Tech C'),
(55,  1,  'Blood Test', '2025-05-02', 'Completed', 'Tech A'),
(120, 3,  'X-Ray',      '2025-05-03', 'Pending',   'Tech B'),
(42,  7,  'MRI',        '2025-05-04', 'Cancelled', 'Tech C'),
(85,  5,  'CT Scan',    '2025-05-05', 'Completed', 'Tech A'),
(13,  9,  'Urine Test', '2025-05-06', 'Completed', 'Tech B'),
(128, 2,  'Blood Test', '2025-05-07', 'Pending',   'Tech C'),
(70,  6,  'X-Ray',      '2025-05-08', 'Completed', 'Tech A'),
(4,   4,  'MRI',        '2025-05-09', 'Completed', 'Tech B'),
(148, 8,  'CT Scan',    '2025-05-10', 'Cancelled', 'Tech C'),
(36,  10, 'Urine Test', '2025-05-11', 'Completed', 'Tech A'),
(110, 1,  'Blood Test', '2025-05-12', 'Pending',   'Tech B'),
(58,  3,  'X-Ray',      '2025-05-13', 'Completed', 'Tech C'),
(24,  7,  'MRI',        '2025-05-14', 'Completed', 'Tech A'),
(91,  5,  'CT Scan',    '2025-05-15', 'Pending',   'Tech B'),
(139, 9,  'Urine Test', '2025-05-16', 'Cancelled', 'Tech C'),
(47,  2,  'Blood Test', '2025-05-17', 'Completed', 'Tech A'),
(103, 6,  'X-Ray',      '2025-05-18', 'Completed', 'Tech B'),
(17,  4,  'MRI',        '2025-05-19', 'Pending',   'Tech C'),
(80,  8,  'CT Scan',    '2025-05-20', 'Completed', 'Tech A'),
(132, 10, 'Urine Test', '2025-05-01', 'Completed', 'Tech B'),
(5,   1,  'Blood Test', '2025-05-02', 'Cancelled', 'Tech C'),
(121, 3,  'X-Ray',      '2025-05-03', 'Completed', 'Tech A'),
(64,  7,  'MRI',        '2025-05-04', 'Pending',   'Tech B'),
(39,  5,  'CT Scan',    '2025-05-05', 'Completed', 'Tech C'),
(107, 9,  'Urine Test', '2025-05-06', 'Completed', 'Tech A'),
(53,  2,  'Blood Test', '2025-05-07', 'Pending',   'Tech B'),
(145, 6,  'X-Ray',      '2025-05-08', 'Cancelled', 'Tech C'),
(20,  4,  'MRI',        '2025-05-09', 'Completed', 'Tech A'),
(82,  8,  'CT Scan',    '2025-05-10', 'Completed', 'Tech B'),
(136, 10, 'Urine Test', '2025-05-11', 'Pending',   'Tech C'),
(26,  1,  'Blood Test', '2025-05-12', 'Completed', 'Tech A'),
(98,  3,  'X-Ray',      '2025-05-13', 'Completed', 'Tech B'),
(44,  7,  'MRI',        '2025-05-14', 'Cancelled', 'Tech C'),
(113, 5,  'CT Scan',    '2025-05-15', 'Completed', 'Tech A'),
(6,   9,  'Urine Test', '2025-05-16', 'Pending',   'Tech B'),
(75,  2,  'Blood Test', '2025-05-17', 'Completed', 'Tech C'),
(129, 6,  'X-Ray',      '2025-05-18', 'Completed', 'Tech A'),
(50,  4,  'MRI',        '2025-05-19', 'Cancelled', 'Tech B'),
(119, 8,  'CT Scan',    '2025-05-20', 'Completed', 'Tech C'),
(32,  10, 'Urine Test', '2025-05-01', 'Pending',   'Tech A'),
(90,  1,  'Blood Test', '2025-05-02', 'Completed', 'Tech B'),
(142, 3,  'X-Ray',      '2025-05-03', 'Completed', 'Tech C'),
(18,  7,  'MRI',        '2025-05-04', 'Pending',   'Tech A'),
(77,  5,  'CT Scan',    '2025-05-05', 'Cancelled', 'Tech B'),
(40,  9,  'Urine Test', '2025-05-06', 'Completed', 'Tech C'),
(105, 2,  'Blood Test', '2025-05-07', 'Completed', 'Tech A'),
(61,  6,  'X-Ray',      '2025-05-08', 'Pending',   'Tech B'),
(127, 4,  'MRI',        '2025-05-09', 'Completed', 'Tech C'),
(15,  8,  'CT Scan',    '2025-05-10', 'Completed', 'Tech A'),
(86,  10, 'Urine Test', '2025-05-11', 'Cancelled', 'Tech B'),
(149, 1,  'Blood Test', '2025-05-12', 'Completed', 'Tech C'),
(34,  3,  'X-Ray',      '2025-05-13', 'Pending',   'Tech A'),
(100, 7,  'MRI',        '2025-05-14', 'Completed', 'Tech B'),
(59,  5,  'CT Scan',    '2025-05-15', 'Completed', 'Tech C'),
(123, 9,  'Urine Test', '2025-05-16', 'Pending',   'Tech A'),
(2,   2,  'Blood Test', '2025-05-17', 'Cancelled', 'Tech B'),
(92,  6,  'X-Ray',      '2025-05-18', 'Completed', 'Tech C'),
(43,  4,  'MRI',        '2025-05-19', 'Completed', 'Tech A'),
(116, 8,  'CT Scan',    '2025-05-20', 'Pending',   'Tech B'),
(68,  10, 'Urine Test', '2025-05-01', 'Completed', 'Tech C'),
(137, 1,  'Blood Test', '2025-05-02', 'Completed', 'Tech A'),
(27,  3,  'X-Ray',      '2025-05-03', 'Cancelled', 'Tech B'),
(81,  7,  'MRI',        '2025-05-04', 'Completed', 'Tech C'),
(111, 5,  'CT Scan',    '2025-05-05', 'Pending',   'Tech A'),
(48,  9,  'Urine Test', '2025-05-06', 'Completed', 'Tech B'),
(130, 2,  'Blood Test', '2025-05-07', 'Completed', 'Tech C'),
(10,  6,  'X-Ray',      '2025-05-08', 'Cancelled', 'Tech A'),
(74,  4,  'MRI',        '2025-05-09', 'Completed', 'Tech B'),
(146, 8,  'CT Scan',    '2025-05-10', 'Pending',   'Tech C'),
(35,  10, 'Urine Test', '2025-05-11', 'Completed', 'Tech A'),
(97,  1,  'Blood Test', '2025-05-12', 'Completed', 'Tech B'),
(56,  3,  'X-Ray',      '2025-05-13', 'Pending',   'Tech C'),
(124, 7,  'MRI',        '2025-05-14', 'Cancelled', 'Tech A'),
(21,  5,  'CT Scan',    '2025-05-15', 'Completed', 'Tech B'),
(83,  9,  'Urine Test', '2025-05-16', 'Completed', 'Tech C'),
(141, 2,  'Blood Test', '2025-05-17', 'Pending',   'Tech A'),
(30,  6,  'X-Ray',      '2025-05-18', 'Completed', 'Tech B'),
(104, 4,  'MRI',        '2025-05-19', 'Completed', 'Tech C'),
(66,  8,  'CT Scan',    '2025-05-20', 'Cancelled', 'Tech A');

select count(*) from Lab_Tests;

select * from Lab_Tests;

INSERT INTO Lab_Reports (test_id, result, remarks, report_date, file_path, approved_by) VALUES
(58, 'Normal', 'Report reviewed', '2025-05-01', '/reports/blood_7725.pdf', 6),
(83, 'Normal', 'Within expected range', '2025-05-10', '/reports/urine_2103.pdf', 3),
(3, 'Critical', 'Requires immediate attention', '2025-05-17', '/reports/xray_4989.pdf', 1),
(93, 'Normal', 'Borderline values noted', '2025-05-13', '/reports/mri_9839.pdf', 3),
(89, 'Critical', 'Consistent with diagnosis', '2025-05-03', '/reports/ecg_8712.pdf', 8),
(95, 'Abnormal', 'Slight deviation observed', '2025-05-05', '/reports/biopsy_3128.pdf', 1),
(57, 'Normal', 'No significant findings', '2025-05-10', '/reports/culture_5831.pdf', 5),
(9, 'Normal', 'Values within tolerance', '2025-05-03', '/reports/thyroid_7089.pdf', 6),
(29, 'Normal', 'Retest recommended', '2025-05-18', '/reports/lipid_2419.pdf', 2),
(109, 'Normal', 'Compared with previous report', '2025-05-14', '/reports/cbc_1916.pdf', 10),
(99, 'Abnormal', 'Report reviewed', '2025-05-11', '/reports/blood_8886.pdf', 6),
(82, 'Abnormal', 'Within expected range', '2025-05-16', '/reports/urine_2940.pdf', 2),
(68, 'Abnormal', 'Requires immediate attention', '2025-05-09', '/reports/xray_5890.pdf', 3),
(2, 'Abnormal', 'Borderline values noted', '2025-05-14', '/reports/mri_6856.pdf', 3),
(62, 'Normal', 'Consistent with diagnosis', '2025-05-09', '/reports/ecg_7421.pdf', 4),
(33, 'Abnormal', 'Slight deviation observed', '2025-05-14', '/reports/biopsy_3377.pdf', 4),
(88, 'Abnormal', 'No significant findings', '2025-05-07', '/reports/culture_8700.pdf', 6),
(96, 'Normal', 'Values within tolerance', '2025-05-01', '/reports/thyroid_7338.pdf', 10),
(60, 'Normal', 'Retest recommended', '2025-05-14', '/reports/lipid_1528.pdf', 4),
(11, 'Abnormal', 'Compared with previous report', '2025-05-03', '/reports/cbc_2508.pdf', 8),
(95, 'Abnormal', 'Report reviewed', '2025-05-08', '/reports/blood_7177.pdf', 3),
(72, 'Normal', 'Within expected range', '2025-05-05', '/reports/urine_3087.pdf', 6),
(13, 'Critical', 'Requires immediate attention', '2025-05-02', '/reports/xray_2585.pdf', 10),
(84, 'Normal', 'Borderline values noted', '2025-05-04', '/reports/mri_6344.pdf', 1),
(73, 'Abnormal', 'Consistent with diagnosis', '2025-05-17', '/reports/ecg_1223.pdf', 6),
(115, 'Critical', 'Slight deviation observed', '2025-05-02', '/reports/biopsy_2504.pdf', 2),
(87, 'Normal', 'No significant findings', '2025-05-08', '/reports/culture_4790.pdf', 2),
(63, 'Abnormal', 'Values within tolerance', '2025-05-02', '/reports/thyroid_7017.pdf', 1),
(89, 'Normal', 'Retest recommended', '2025-05-12', '/reports/lipid_3776.pdf', 3),
(88, 'Critical', 'Compared with previous report', '2025-05-05', '/reports/cbc_1419.pdf', 8),
(68, 'Normal', 'Report reviewed', '2025-05-02', '/reports/blood_6015.pdf', 1),
(53, 'Normal', 'Within expected range', '2025-05-12', '/reports/urine_4753.pdf', 4),
(56, 'Abnormal', 'Requires immediate attention', '2025-05-05', '/reports/xray_9115.pdf', 9),
(18, 'Critical', 'Borderline values noted', '2025-05-11', '/reports/mri_6182.pdf', 4),
(13, 'Abnormal', 'Consistent with diagnosis', '2025-05-01', '/reports/ecg_8856.pdf', 5),
(60, 'Critical', 'Slight deviation observed', '2025-05-13', '/reports/biopsy_3375.pdf', 4),
(56, 'Normal', 'No significant findings', '2025-05-08', '/reports/culture_3034.pdf', 2),
(63, 'Critical', 'Values within tolerance', '2025-05-03', '/reports/thyroid_8305.pdf', 10),
(105, 'Normal', 'Retest recommended', '2025-05-05', '/reports/lipid_6723.pdf', 2),
(35, 'Critical', 'Compared with previous report', '2025-05-02', '/reports/cbc_6410.pdf', 8),
(98, 'Abnormal', 'Report reviewed', '2025-05-06', '/reports/blood_3668.pdf', 2),
(63, 'Normal', 'Within expected range', '2025-05-12', '/reports/urine_6704.pdf', 6),
(119, 'Critical', 'Requires immediate attention', '2025-05-13', '/reports/xray_4209.pdf', 7),
(10, 'Critical', 'Borderline values noted', '2025-05-05', '/reports/mri_4344.pdf', 8),
(6, 'Critical', 'Consistent with diagnosis', '2025-05-14', '/reports/ecg_3918.pdf', 1),
(111, 'Abnormal', 'Slight deviation observed', '2025-05-18', '/reports/biopsy_8693.pdf', 5),
(76, 'Abnormal', 'No significant findings', '2025-05-08', '/reports/culture_1455.pdf', 9),
(9, 'Normal', 'Values within tolerance', '2025-05-02', '/reports/thyroid_4293.pdf', 6),
(91, 'Normal', 'Retest recommended', '2025-05-19', '/reports/lipid_9928.pdf', 7),
(96, 'Abnormal', 'Compared with previous report', '2025-05-08', '/reports/cbc_2567.pdf', 2),
(112, 'Critical', 'Report reviewed', '2025-05-06', '/reports/blood_7276.pdf', 1),
(92, 'Normal', 'Within expected range', '2025-05-11', '/reports/urine_8251.pdf', 9),
(104, 'Normal', 'Requires immediate attention', '2025-05-02', '/reports/xray_6940.pdf', 1),
(80, 'Abnormal', 'Borderline values noted', '2025-05-01', '/reports/mri_6385.pdf', 7),
(114, 'Normal', 'Consistent with diagnosis', '2025-05-11', '/reports/ecg_9669.pdf', 7),
(27, 'Normal', 'Slight deviation observed', '2025-05-03', '/reports/biopsy_1310.pdf', 5),
(105, 'Normal', 'No significant findings', '2025-05-05', '/reports/culture_3768.pdf', 7),
(93, 'Abnormal', 'Values within tolerance', '2025-05-01', '/reports/thyroid_2425.pdf', 4),
(36, 'Abnormal', 'Retest recommended', '2025-05-09', '/reports/lipid_1545.pdf', 5),
(59, 'Normal', 'Compared with previous report', '2025-05-01', '/reports/cbc_9345.pdf', 4),
(38, 'Normal', 'Report reviewed', '2025-05-20', '/reports/blood_6259.pdf', 4),
(60, 'Abnormal', 'Within expected range', '2025-05-01', '/reports/urine_9183.pdf', 2),
(52, 'Abnormal', 'Requires immediate attention', '2025-05-04', '/reports/xray_4143.pdf', 7),
(48, 'Normal', 'Borderline values noted', '2025-05-17', '/reports/mri_8511.pdf', 9),
(79, 'Abnormal', 'Consistent with diagnosis', '2025-05-07', '/reports/ecg_3360.pdf', 10),
(96, 'Critical', 'Slight deviation observed', '2025-05-14', '/reports/biopsy_1084.pdf', 1),
(115, 'Normal', 'No significant findings', '2025-05-18', '/reports/culture_2133.pdf', 8),
(46, 'Critical', 'Values within tolerance', '2025-05-17', '/reports/thyroid_2305.pdf', 10),
(80, 'Critical', 'Retest recommended', '2025-05-05', '/reports/lipid_5054.pdf', 3),
(85, 'Abnormal', 'Compared with previous report', '2025-05-14', '/reports/cbc_6197.pdf', 7),
(102, 'Normal', 'Report reviewed', '2025-05-06', '/reports/blood_3282.pdf', 7),
(97, 'Normal', 'Within expected range', '2025-05-08', '/reports/urine_8052.pdf', 8),
(47, 'Abnormal', 'Requires immediate attention', '2025-05-17', '/reports/xray_6936.pdf', 4),
(21, 'Normal', 'Borderline values noted', '2025-05-18', '/reports/mri_3593.pdf', 9),
(33, 'Critical', 'Consistent with diagnosis', '2025-05-03', '/reports/ecg_5254.pdf', 8),
(6, 'Normal', 'Slight deviation observed', '2025-05-09', '/reports/biopsy_7904.pdf', 8),
(29, 'Normal', 'No significant findings', '2025-05-14', '/reports/culture_6973.pdf', 2),
(67, 'Normal', 'Values within tolerance', '2025-05-02', '/reports/thyroid_5389.pdf', 10),
(32, 'Abnormal', 'Retest recommended', '2025-05-19', '/reports/lipid_9290.pdf', 10),
(32, 'Normal', 'Compared with previous report', '2025-05-14', '/reports/cbc_7979.pdf', 5),
(89, 'Abnormal', 'Report reviewed', '2025-05-01', '/reports/blood_6120.pdf', 4),
(56, 'Normal', 'Within expected range', '2025-05-07', '/reports/urine_4231.pdf', 7),
(119, 'Abnormal', 'Requires immediate attention', '2025-05-04', '/reports/xray_2595.pdf', 7),
(105, 'Abnormal', 'Borderline values noted', '2025-05-10', '/reports/mri_9660.pdf', 3),
(17, 'Critical', 'Consistent with diagnosis', '2025-05-01', '/reports/ecg_4513.pdf', 6),
(10, 'Normal', 'Slight deviation observed', '2025-05-20', '/reports/biopsy_3290.pdf', 5),
(63, 'Abnormal', 'No significant findings', '2025-05-14', '/reports/culture_2029.pdf', 5),
(80, 'Critical', 'Values within tolerance', '2025-05-06', '/reports/thyroid_8346.pdf', 2),
(42, 'Normal', 'Retest recommended', '2025-05-06', '/reports/lipid_1447.pdf', 8),
(111, 'Normal', 'Compared with previous report', '2025-05-08', '/reports/cbc_4021.pdf', 7),
(102, 'Abnormal', 'Report reviewed', '2025-05-10', '/reports/blood_1296.pdf', 2),
(3, 'Normal', 'Within expected range', '2025-05-19', '/reports/urine_4128.pdf', 2),
(5, 'Abnormal', 'Requires immediate attention', '2025-05-16', '/reports/xray_4669.pdf', 7),
(106, 'Normal', 'Borderline values noted', '2025-05-05', '/reports/mri_5653.pdf', 6),
(62, 'Abnormal', 'Consistent with diagnosis', '2025-05-11', '/reports/ecg_1985.pdf', 8),
(62, 'Critical', 'Slight deviation observed', '2025-05-05', '/reports/biopsy_9449.pdf', 7),
(24, 'Critical', 'No significant findings', '2025-05-02', '/reports/culture_7224.pdf', 2),
(42, 'Critical', 'Values within tolerance', '2025-05-11', '/reports/thyroid_7439.pdf', 5),
(118, 'Normal', 'Retest recommended', '2025-05-17', '/reports/lipid_2807.pdf', 5),
(6, 'Critical', 'Compared with previous report', '2025-05-03', '/reports/cbc_5204.pdf', 8);

select * from Lab_Reports;

INSERT INTO Billing (patient_id, total_amount, bill_date, tax_amount, discount, final_amount, payment_status) VALUES
(3, 2678, '2025-05-09', 237, 488, 2427, 'Paid'),
(98, 5205, '2025-05-03', 429, 216, 5418, 'Pending'),
(21, 5988, '2025-05-13', 464, 378, 6074, 'Cancelled'),
(65, 2224, '2025-05-06', 216, 90, 2350, 'Paid'),
(95, 1083, '2025-05-06', 100, 277, 906, 'Pending'),
(54, 4516, '2025-05-18', 204, 460, 4260, 'Cancelled'),
(106, 2648, '2025-05-20', 547, 22, 3173, 'Paid'),
(139, 5767, '2025-05-16', 314, 27, 6054, 'Pending'),
(38, 1898, '2025-05-02', 312, 484, 1726, 'Cancelled'),
(115, 5925, '2025-05-20', 293, 171, 6047, 'Paid'),
(127, 3883, '2025-05-13', 567, 212, 4238, 'Pending'),
(111, 2398, '2025-05-04', 388, 23, 2763, 'Cancelled'),
(140, 4730, '2025-05-10', 434, 118, 5046, 'Paid'),
(125, 4082, '2025-05-11', 482, 255, 4309, 'Pending'),
(54, 5867, '2025-05-01', 184, 174, 5877, 'Cancelled'),
(68, 2559, '2025-05-01', 425, 455, 2529, 'Paid'),
(110, 1360, '2025-05-03', 298, 141, 1517, 'Pending'),
(43, 3469, '2025-05-17', 591, 388, 3672, 'Cancelled'),
(138, 5517, '2025-05-08', 336, 109, 5744, 'Paid'),
(84, 3777, '2025-05-12', 563, 197, 4143, 'Pending'),
(62, 5068, '2025-05-02', 421, 373, 5116, 'Cancelled'),
(123, 2322, '2025-05-01', 477, 276, 2523, 'Paid'),
(143, 2198, '2025-05-15', 526, 319, 2405, 'Pending'),
(110, 4054, '2025-05-06', 500, 53, 4501, 'Cancelled'),
(105, 3334, '2025-05-05', 279, 321, 3292, 'Paid'),
(137, 5419, '2025-05-03', 341, 112, 5648, 'Pending'),
(7, 3288, '2025-05-19', 237, 334, 3191, 'Cancelled'),
(111, 1251, '2025-05-07', 225, 131, 1345, 'Paid'),
(25, 3022, '2025-05-04', 156, 51, 3127, 'Pending'),
(148, 3198, '2025-05-07', 228, 464, 2962, 'Cancelled'),
(92, 1340, '2025-05-03', 287, 307, 1320, 'Paid'),
(11, 3402, '2025-05-03', 209, 390, 3221, 'Pending'),
(20, 5389, '2025-05-08', 139, 58, 5470, 'Cancelled'),
(137, 3452, '2025-05-12', 456, 114, 3794, 'Paid'),
(131, 2983, '2025-05-20', 233, 367, 2849, 'Pending'),
(24, 1078, '2025-05-01', 339, 65, 1352, 'Cancelled'),
(62, 5209, '2025-05-05', 172, 109, 5272, 'Paid'),
(16, 3041, '2025-05-12', 252, 297, 2996, 'Pending'),
(145, 2146, '2025-05-01', 300, 353, 2093, 'Cancelled'),
(120, 2804, '2025-05-19', 224, 156, 2872, 'Paid'),
(14, 2634, '2025-05-15', 231, 162, 2703, 'Pending'),
(78, 3513, '2025-05-03', 264, 392, 3385, 'Cancelled'),
(28, 3955, '2025-05-10', 434, 279, 4110, 'Paid'),
(14, 5782, '2025-05-03', 373, 304, 5851, 'Pending'),
(140, 1733, '2025-05-01', 331, 104, 1960, 'Cancelled'),
(108, 5522, '2025-05-05', 416, 168, 5770, 'Paid'),
(82, 2857, '2025-05-10', 264, 229, 2892, 'Pending'),
(110, 3136, '2025-05-07', 295, 340, 3091, 'Cancelled'),
(7, 2469, '2025-05-02', 581, 323, 2727, 'Paid'),
(139, 5350, '2025-05-07', 550, 107, 5793, 'Pending'),
(50, 2735, '2025-05-14', 231, 71, 2895, 'Cancelled'),
(11, 1100, '2025-05-10', 435, 20, 1515, 'Paid'),
(7, 1828, '2025-05-08', 511, 456, 1883, 'Pending'),
(73, 2303, '2025-05-19', 514, 84, 2733, 'Cancelled'),
(70, 4772, '2025-05-03', 556, 488, 4840, 'Paid'),
(72, 4778, '2025-05-15', 548, 235, 5091, 'Pending'),
(50, 4283, '2025-05-03', 202, 279, 4206, 'Cancelled'),
(144, 5875, '2025-05-13', 127, 355, 5647, 'Paid'),
(135, 1259, '2025-05-18', 486, 400, 1345, 'Pending'),
(121, 5582, '2025-05-14', 584, 354, 5812, 'Cancelled'),
(67, 5530, '2025-05-03', 167, 67, 5630, 'Paid'),
(16, 4017, '2025-05-12', 147, 377, 3787, 'Pending'),
(93, 4281, '2025-05-06', 583, 71, 4793, 'Cancelled'),
(90, 2024, '2025-05-19', 484, 329, 2179, 'Paid'),
(4, 5395, '2025-05-17', 491, 221, 5665, 'Pending'),
(65, 3933, '2025-05-04', 515, 473, 3975, 'Cancelled'),
(20, 2972, '2025-05-20', 297, 429, 2840, 'Paid'),
(11, 4159, '2025-05-09', 371, 168, 4362, 'Pending'),
(45, 5432, '2025-05-10', 238, 423, 5247, 'Cancelled'),
(31, 3385, '2025-05-10', 398, 323, 3460, 'Paid'),
(129, 4626, '2025-05-16', 589, 45, 5170, 'Pending'),
(34, 5500, '2025-05-18', 537, 371, 5666, 'Cancelled'),
(70, 5437, '2025-05-01', 265, 168, 5534, 'Paid'),
(100, 5471, '2025-05-11', 114, 5, 5580, 'Pending'),
(58, 1980, '2025-05-09', 304, 451, 1833, 'Cancelled'),
(33, 1195, '2025-05-14', 223, 218, 1200, 'Paid'),
(79, 3051, '2025-05-03', 358, 82, 3327, 'Pending'),
(20, 5245, '2025-05-11', 576, 404, 5417, 'Cancelled'),
(93, 2665, '2025-05-11', 403, 136, 2932, 'Paid'),
(107, 1011, '2025-05-02', 474, 43, 1442, 'Pending'),
(77, 4349, '2025-05-09', 391, 235, 4505, 'Cancelled'),
(138, 3471, '2025-05-14', 589, 110, 3950, 'Paid'),
(22, 5204, '2025-05-18', 104, 275, 5033, 'Pending'),
(39, 3270, '2025-05-03', 424, 15, 3679, 'Cancelled'),
(40, 1873, '2025-05-03', 547, 421, 1999, 'Paid'),
(133, 1360, '2025-05-17', 396, 300, 1456, 'Pending'),
(145, 3333, '2025-05-11', 250, 452, 3131, 'Cancelled'),
(109, 2336, '2025-05-15', 522, 45, 2813, 'Paid'),
(4, 3267, '2025-05-12', 333, 359, 3241, 'Pending'),
(42, 3365, '2025-05-06', 327, 469, 3223, 'Cancelled'),
(88, 1887, '2025-05-02', 419, 317, 1989, 'Paid'),
(120, 5666, '2025-05-16', 326, 24, 5968, 'Pending'),
(31, 5647, '2025-05-01', 318, 351, 5614, 'Cancelled'),
(120, 4005, '2025-05-14', 312, 386, 3931, 'Paid'),
(81, 1400, '2025-05-19', 287, 370, 1317, 'Pending'),
(75, 4943, '2025-05-20', 515, 308, 5150, 'Cancelled'),
(15, 3697, '2025-05-08', 310, 432, 3575, 'Paid'),
(131, 4002, '2025-05-05', 273, 20, 4255, 'Pending'),
(65, 5533, '2025-05-11', 229, 125, 5637, 'Cancelled'),
(136, 4269, '2025-05-07', 227, 303, 4193, 'Paid'),
(94, 2947, '2025-05-20', 317, 356, 2908, 'Pending'),
(100, 2154, '2025-05-20', 146, 401, 1899, 'Cancelled'),
(112, 1514, '2025-05-03', 484, 163, 1835, 'Paid'),
(150, 4337, '2025-05-18', 286, 149, 4474, 'Pending'),
(77, 4039, '2025-05-15', 515, 161, 4393, 'Cancelled'),
(79, 3238, '2025-05-11', 230, 150, 3318, 'Paid'),
(143, 2521, '2025-05-01', 464, 50, 2935, 'Pending'),
(7, 4177, '2025-05-15', 413, 216, 4374, 'Cancelled'),
(140, 2453, '2025-05-20', 551, 13, 2991, 'Paid'),
(137, 3255, '2025-05-03', 258, 330, 3183, 'Pending'),
(118, 4898, '2025-05-05', 162, 418, 4642, 'Cancelled'),
(88, 5468, '2025-05-11', 411, 6, 5873, 'Paid'),
(20, 5576, '2025-05-03', 433, 31, 5978, 'Pending'),
(117, 4475, '2025-05-12', 534, 8, 5001, 'Cancelled'),
(47, 2720, '2025-05-02', 575, 464, 2831, 'Paid'),
(54, 5723, '2025-05-20', 335, 91, 5967, 'Pending'),
(21, 3673, '2025-05-04', 418, 465, 3626, 'Cancelled'),
(91, 2557, '2025-05-05', 298, 388, 2467, 'Paid'),
(69, 1442, '2025-05-10', 321, 352, 1411, 'Pending'),
(41, 1358, '2025-05-10', 140, 55, 1443, 'Cancelled'),
(130, 1601, '2025-05-15', 159, 96, 1664, 'Paid'),
(88, 1681, '2025-05-15', 131, 470, 1342, 'Pending'),
(92, 2400, '2025-05-03', 457, 94, 2763, 'Cancelled'),
(96, 2386, '2025-05-19', 568, 141, 2813, 'Paid'),
(65, 1095, '2025-05-05', 379, 344, 1130, 'Pending'),
(75, 5544, '2025-05-17', 253, 171, 5626, 'Cancelled'),
(112, 5870, '2025-05-09', 452, 178, 6144, 'Paid'),
(111, 1719, '2025-05-12', 451, 96, 2074, 'Pending'),
(1, 2480, '2025-05-16', 455, 321, 2614, 'Cancelled'),
(59, 2119, '2025-05-13', 490, 31, 2578, 'Paid'),
(96, 1668, '2025-05-09', 405, 205, 1868, 'Pending'),
(17, 1195, '2025-05-04', 319, 30, 1484, 'Cancelled'),
(95, 4177, '2025-05-07', 165, 245, 4097, 'Paid'),
(79, 5483, '2025-05-17', 503, 158, 5828, 'Pending'),
(114, 3219, '2025-05-17', 446, 317, 3348, 'Cancelled'),
(70, 1347, '2025-05-17', 339, 434, 1252, 'Paid'),
(134, 1182, '2025-05-02', 370, 344, 1208, 'Pending'),
(89, 4045, '2025-05-10', 286, 291, 4040, 'Cancelled'),
(9, 3836, '2025-05-03', 451, 469, 3818, 'Paid'),
(66, 3580, '2025-05-17', 322, 173, 3729, 'Pending'),
(4, 5016, '2025-05-05', 241, 306, 4951, 'Cancelled'),
(146, 5515, '2025-05-16', 578, 130, 5963, 'Paid'),
(103, 1571, '2025-05-10', 256, 327, 1500, 'Pending'),
(16, 5991, '2025-05-11', 224, 299, 5916, 'Cancelled'),
(63, 1693, '2025-05-16', 497, 39, 2151, 'Paid'),
(123, 3157, '2025-05-15', 232, 177, 3212, 'Pending'),
(36, 5033, '2025-05-10', 551, 66, 5518, 'Cancelled'),
(102, 4293, '2025-05-02', 558, 440, 4411, 'Paid'),
(70, 1759, '2025-05-10', 297, 404, 1652, 'Pending'),
(133, 5100, '2025-05-03', 126, 114, 5112, 'Cancelled');

select * from Billing;

INSERT INTO Payments (bill_id, amount_paid, payment_mode, payment_date, transaction_id, payment_gateway, status) VALUES
(3, 4405, 'Cash', '2025-05-14', '85d33acc-0f73-4bb4-8c2f-6c9b3b13feef', 'None', 'Success'),
(116, 1011, 'Card', '2025-05-11', '5f115798-1909-4008-a4f3-9a66937cee48', 'Razorpay', 'Success'),
(119, 3193, 'UPI', '2025-05-08', '3f43ec8b-463f-4176-8ad9-8e90823eef59', 'GooglePay', 'Failed'),
(17, 3031, 'Cash', '2025-05-01', '35d6442c-44e3-4106-b17e-31728ce77cbb', 'None', 'Success'),
(123, 2894, 'Card', '2025-05-02', 'dc11a29a-3cd8-42b5-9344-bec565c76e75', 'Stripe', 'Failed'),
(130, 3699, 'UPI', '2025-05-16', '1bd2c014-8a45-4902-8f13-894acd07aabf', 'Razorpay', 'Failed'),
(25, 3463, 'Cash', '2025-05-05', '2832f6d9-dd6e-4906-abec-29dfaabcffaa', 'None', 'Success'),
(144, 1240, 'Card', '2025-05-09', '436f2ffd-193a-4aec-a037-5845c25ba020', 'Razorpay', 'Success'),
(31, 4328, 'UPI', '2025-05-10', 'f0e3a016-cbcf-4ab6-bdc0-c780723304a9', 'GooglePay', 'Failed'),
(116, 3964, 'Cash', '2025-05-20', '33cc9e3e-d386-4188-8463-cd0feb2a821e', 'None', 'Success'),
(131, 2326, 'Card', '2025-05-05', '75550b54-135f-4681-9bfe-3ca8e888c67a', 'Stripe', 'Success'),
(100, 3580, 'UPI', '2025-05-02', '700c7ee5-d200-416e-9357-e581fee34396', 'PhonePe', 'Failed'),
(61, 3743, 'Cash', '2025-05-19', 'f0263547-8a5d-4a35-8fc2-d5344034353f', 'None', 'Success'),
(52, 3505, 'Card', '2025-05-08', '51eeba92-f378-4444-9959-babb1d4bf02d', 'Stripe', 'Success'),
(148, 5643, 'UPI', '2025-05-06', 'f4fb30a8-bf74-48b9-bca8-6707e92460b8', 'PhonePe', 'Success'),
(43, 5932, 'Cash', '2025-05-03', 'e8ede492-f165-4c4a-ab4b-310e8043b386', 'None', 'Success'),
(42, 2591, 'Card', '2025-05-12', '2a9ed9f0-ceef-4792-9e4b-a05128b2db9b', 'Stripe', 'Failed'),
(38, 4031, 'UPI', '2025-05-11', 'a661e399-bb0d-4ec9-92f8-0103dd41e4b7', 'GooglePay', 'Failed'),
(139, 1814, 'Cash', '2025-05-10', '14b30374-69a7-443f-9fe6-678e45952208', 'None', 'Success'),
(142, 4348, 'Card', '2025-05-08', 'eb08e3bb-17dd-4108-a81d-226f89dec805', 'Razorpay', 'Failed'),
(134, 5264, 'UPI', '2025-05-18', '77c4cb3e-12cf-4b52-9bdc-36a7cecea48d', 'Razorpay', 'Failed'),
(85, 1629, 'Cash', '2025-05-15', '37f3a602-4371-4e7a-be22-f56463b50863', 'None', 'Success'),
(61, 3333, 'Card', '2025-05-07', 'c22a6f79-1821-4af7-af61-844df87f7520', 'Razorpay', 'Failed'),
(83, 2705, 'UPI', '2025-05-14', 'a8722e35-3467-4683-a4a6-7cc811a49d4a', 'PhonePe', 'Success'),
(127, 5961, 'Cash', '2025-05-08', 'afde36ae-cd33-49aa-a3d1-4be73cef8cd3', 'None', 'Success'),
(126, 3460, 'Card', '2025-05-11', '347884e9-1d6e-4b14-bffe-148b7ce7f06a', 'Stripe', 'Failed'),
(73, 1419, 'UPI', '2025-05-08', 'fae6ce5b-7abb-4c77-9a60-630299a3829a', 'PhonePe', 'Success'),
(48, 2441, 'Cash', '2025-05-05', '9f6039f1-40a8-4b16-ad5f-394fcf8498fc', 'None', 'Success'),
(77, 4396, 'Card', '2025-05-15', 'aa0e402c-bef9-474f-a610-ef0bfaa7ad82', 'Razorpay', 'Success'),
(52, 1262, 'UPI', '2025-05-11', 'd06c1a2a-7342-45cb-a5c8-9b5d53eadaf9', 'GooglePay', 'Failed'),
(39, 5638, 'Cash', '2025-05-12', 'ef9a9f4c-4da9-45cb-b5fb-63ac2a650624', 'None', 'Success'),
(39, 1029, 'Card', '2025-05-05', 'ecb5bd1d-fb59-495d-97a9-549bc2e09f1d', 'Stripe', 'Failed'),
(43, 3594, 'UPI', '2025-05-12', 'ddd3b5ba-15ca-4728-9ea0-bf14b5532d9d', 'GooglePay', 'Failed'),
(65, 4121, 'Cash', '2025-05-11', '06ff5617-e096-4b53-b3f9-40fbfc33c3c6', 'None', 'Success'),
(56, 2578, 'Card', '2025-05-17', '7289dfc8-9a82-4518-8b46-a090119d75d7', 'Stripe', 'Failed'),
(105, 3815, 'UPI', '2025-05-05', '56e971fe-f71b-4b7b-a7e3-e86bc0b2aac1', 'PhonePe', 'Failed'),
(138, 3229, 'Cash', '2025-05-14', 'd221dc5c-01f0-442f-8426-f241abc53c3d', 'None', 'Success'),
(81, 1518, 'Card', '2025-05-08', '130f9ded-0904-4358-b9c2-854df4367149', 'Stripe', 'Failed'),
(35, 1389, 'UPI', '2025-05-13', '0cb81bec-ba01-405e-ae1d-b2d8cd5e5f1a', 'GooglePay', 'Success'),
(96, 5734, 'Cash', '2025-05-09', '2c8d00cb-011f-4f7b-b95c-b9272e489255', 'None', 'Success'),
(116, 1556, 'Card', '2025-05-04', '7031cc81-85de-4895-b7af-4221be901f44', 'Stripe', 'Success'),
(88, 3459, 'UPI', '2025-05-12', '1356c5b4-e778-4d0e-9552-4f898a6c30e2', 'PhonePe', 'Success'),
(139, 4116, 'Cash', '2025-05-10', '5983c22e-70de-4b4e-b9a8-e383a7edd227', 'None', 'Success'),
(108, 1822, 'Card', '2025-05-16', '56b9d9c4-0957-447c-829f-2ca688fe7c09', 'Stripe', 'Failed'),
(63, 4326, 'UPI', '2025-05-07', '1d3dc25d-3186-40a8-b79c-de733d0f5a4c', 'PhonePe', 'Failed'),
(46, 5822, 'Cash', '2025-05-05', '0e8b4e7a-3fc1-4719-9b2c-321a26bd855e', 'None', 'Success'),
(5, 1453, 'Card', '2025-05-10', '306b4907-205e-42f9-8331-d3768a286a0d', 'Razorpay', 'Failed'),
(150, 1465, 'UPI', '2025-05-10', '71ef9f04-086e-4f1f-ab7e-1962320d447c', 'PhonePe', 'Failed'),
(71, 2339, 'Cash', '2025-05-19', 'e738ab25-440a-45d8-b2f2-f5331bbac4dd', 'None', 'Success'),
(65, 1029, 'Card', '2025-05-13', '09a48413-1348-41c9-a9bc-b0bae1a962a2', 'Stripe', 'Success'),
(111, 5648, 'UPI', '2025-05-15', '3a718ed6-b353-4c56-9942-e76611d4db9a', 'PhonePe', 'Failed'),
(148, 3666, 'Cash', '2025-05-16', 'ad111182-2f7b-46b3-ab27-a1c8a1ea203e', 'None', 'Success'),
(90, 5003, 'Card', '2025-05-19', '4906e7b3-e957-4242-931b-49ccce2f6b8e', 'Stripe', 'Success'),
(149, 5009, 'UPI', '2025-05-15', '4ed19946-db76-43a3-a902-fdcbc7f9f200', 'PhonePe', 'Success'),
(35, 5291, 'Cash', '2025-05-17', '016aec40-1cea-4d4a-b320-82aa2a42cd37', 'None', 'Success'),
(73, 4619, 'Card', '2025-05-05', 'a44642fb-8fbd-4574-bfa8-3daa26f8ed3d', 'Stripe', 'Success'),
(120, 3355, 'UPI', '2025-05-08', '46096034-227e-47b3-8c2c-60284ed47ea0', 'PhonePe', 'Failed'),
(8, 3093, 'Cash', '2025-05-07', '08b8295a-973b-4d53-a112-17cad3b60e26', 'None', 'Success'),
(65, 4898, 'Card', '2025-05-01', '4ebf161e-96a0-4be3-ace1-6cddb2dcc46a', 'Razorpay', 'Success'),
(95, 2496, 'UPI', '2025-05-09', 'b86920a0-1fe6-4feb-99ed-411dd37d04d2', 'PhonePe', 'Failed'),
(36, 1920, 'Cash', '2025-05-18', '2825ec8f-3909-4f4f-9816-d9c120ec91fb', 'None', 'Success'),
(78, 5760, 'Card', '2025-05-08', 'f2526d4d-1f4a-4df0-bc15-cea1d4a2b2cd', 'Razorpay', 'Failed'),
(38, 2336, 'UPI', '2025-05-06', '253cc78b-3166-44e0-96a8-da3350cf4266', 'Razorpay', 'Success'),
(91, 4128, 'Cash', '2025-05-02', '6e752dfb-d6f3-4ed6-bf81-2c35d67b66aa', 'None', 'Success'),
(79, 5574, 'Card', '2025-05-10', 'c484c0fa-b0a1-4a58-af87-342fef4181de', 'Razorpay', 'Success'),
(69, 4158, 'UPI', '2025-05-05', 'e4a4701c-dd88-4a10-8b17-3b075a4d8f9d', 'PhonePe', 'Failed'),
(48, 3785, 'Cash', '2025-05-01', '9689cba8-10d9-4ede-a0c9-0a582ce153a8', 'None', 'Success'),
(38, 3170, 'Card', '2025-05-12', 'd2fc90fd-e1e1-40ee-abdb-5da653de021d', 'Stripe', 'Failed'),
(102, 2932, 'UPI', '2025-05-09', 'f32a9c42-95c9-4370-9efe-40b16654dfff', 'GooglePay', 'Failed'),
(84, 5089, 'Cash', '2025-05-01', 'ba763ce2-a89e-41d0-8dff-59608abf6397', 'None', 'Success'),
(64, 1251, 'Card', '2025-05-19', '464695ec-bd0a-4ce4-80a9-23454acbb6ad', 'Razorpay', 'Success'),
(50, 1972, 'UPI', '2025-05-03', '516e76f0-1db0-42eb-bfb5-9c434c565f75', 'PhonePe', 'Failed'),
(61, 3207, 'Cash', '2025-05-12', '9dcb4173-54eb-4f78-bb47-5f8fefb720ba', 'None', 'Success'),
(8, 5925, 'Card', '2025-05-18', 'ab21e309-e48a-4ba2-adb9-dfe91995838b', 'Razorpay', 'Success'),
(136, 2118, 'UPI', '2025-05-13', 'bc2696a5-6334-4d2f-b713-50e9a7b796fd', 'PhonePe', 'Failed'),
(136, 1797, 'Cash', '2025-05-19', '79529baa-d9a4-4592-a049-9971cdacc131', 'None', 'Success'),
(55, 4980, 'Card', '2025-05-03', '34681a39-93fd-4f72-8533-f1795e830d61', 'Razorpay', 'Failed'),
(14, 3337, 'UPI', '2025-05-20', 'c65c16cd-674d-4992-8a36-377cce21844d', 'PhonePe', 'Success'),
(20, 1316, 'Cash', '2025-05-08', '8f0ccd37-427c-46d4-b174-144d58078a27', 'None', 'Success'),
(128, 3766, 'Card', '2025-05-09', '438d54a8-f6b5-42ca-ba30-a3bda2a0bd38', 'Stripe', 'Success'),
(108, 4817, 'UPI', '2025-05-03', 'f8c30d7b-fd90-4360-9028-16735463892f', 'Razorpay', 'Failed'),
(101, 1891, 'Cash', '2025-05-07', 'ad7d148b-bb17-42ee-9009-a7389b435eec', 'None', 'Success'),
(6, 5918, 'Card', '2025-05-04', '25e59ea7-eb8e-409b-bf0f-54bcac305b4f', 'Razorpay', 'Failed'),
(118, 4523, 'UPI', '2025-05-15', 'cc6788e2-61a6-4ba3-b42c-5e7efc5f28a6', 'Razorpay', 'Success'),
(61, 5317, 'Cash', '2025-05-08', '6a200927-44d2-4a75-b9aa-abe81ce48b18', 'None', 'Success'),
(90, 3020, 'Card', '2025-05-09', '0def0888-669c-478a-b81c-6d5b01370640', 'Stripe', 'Failed'),
(146, 1337, 'UPI', '2025-05-19', '01dac5ec-1526-4a92-a56e-124b307d27cd', 'GooglePay', 'Failed'),
(37, 4210, 'Cash', '2025-05-17', '011fe77f-0d30-4a4e-a16f-272694d3b9bd', 'None', 'Success'),
(148, 5977, 'Card', '2025-05-19', '2723dbd9-8c76-44a0-afbf-16fd13df4d11', 'Razorpay', 'Failed'),
(37, 2771, 'UPI', '2025-05-14', 'a628ca84-fab1-4ca6-9b79-737f2c62fa57', 'Razorpay', 'Success'),
(58, 1671, 'Cash', '2025-05-17', '2ba53587-9723-45e0-883a-4b5cb10c3409', 'None', 'Success'),
(120, 1655, 'Card', '2025-05-20', '8f8cd7d8-8df6-47c7-a6ea-4b3257b7e003', 'Stripe', 'Failed'),
(50, 1964, 'UPI', '2025-05-15', 'f8b570d9-d681-40ca-a797-21157bfa18ea', 'GooglePay', 'Failed'),
(148, 2350, 'Cash', '2025-05-10', '3f3e1373-e98b-400f-aff8-ba6ddd3834f3', 'None', 'Success'),
(134, 5133, 'Card', '2025-05-18', 'c59129c4-1d5b-4cb1-884a-cb4f747d30b7', 'Razorpay', 'Success'),
(132, 5286, 'UPI', '2025-05-13', '8ff7f059-c114-4488-8320-d996307501dd', 'GooglePay', 'Failed'),
(61, 2466, 'Cash', '2025-05-06', 'f0d6db34-fa9e-4a3f-bc57-be2efde07745', 'None', 'Success'),
(123, 4108, 'Card', '2025-05-16', '01294900-6e50-4a24-9cb5-79cb707fd02b', 'Stripe', 'Success'),
(64, 2107, 'UPI', '2025-05-04', '5b1c7203-0717-4f8d-8275-dcd8c5b9d3c3', 'Razorpay', 'Success'),
(144, 4745, 'Cash', '2025-05-14', 'a4f46470-faa2-4a31-948a-53a8ae42ec39', 'None', 'Success'),
(59, 1514, 'Card', '2025-05-02', 'cd0acc93-4c24-44e3-ac11-93650d29bd63', 'Razorpay', 'Failed'),
(29, 4932, 'UPI', '2025-05-17', '1348f338-aec8-4c08-ae78-fe98476eadcf', 'PhonePe', 'Failed'),
(96, 3752, 'Cash', '2025-05-20', 'c5a0cc46-1c04-4309-bb91-8ea98650926a', 'None', 'Success'),
(98, 3858, 'Card', '2025-05-05', 'fd6d8b75-1d86-4a97-baa2-56c1fe85eef1', 'Stripe', 'Success'),
(52, 5313, 'UPI', '2025-05-19', '7cd86495-ad6f-40c3-abbd-0039175b795f', 'GooglePay', 'Success'),
(44, 2039, 'Cash', '2025-05-12', '103c3881-a55b-418c-9264-4a1c8211f084', 'None', 'Success'),
(64, 3451, 'Card', '2025-05-18', '7e27777f-5d72-4f59-a131-2d13c72cbcbe', 'Razorpay', 'Success'),
(24, 3355, 'UPI', '2025-05-20', '72338234-c4a6-4ef2-bf3d-62d27fccc45f', 'PhonePe', 'Failed'),
(4, 3285, 'Cash', '2025-05-07', '7d1a125b-0e70-4bae-aca1-df3e228a730b', 'None', 'Success'),
(52, 5268, 'Card', '2025-05-03', '169be075-8c10-40e5-9a0e-355598d77b9e', 'Stripe', 'Failed'),
(7, 3722, 'UPI', '2025-05-11', '1152a930-d97a-4ae9-9c96-bb155315f4af', 'Razorpay', 'Success'),
(43, 4474, 'Cash', '2025-05-01', '678f3d39-a8c4-4a42-bfc7-e3ec52eef007', 'None', 'Success'),
(6, 5393, 'Card', '2025-05-12', '6045e5a7-64db-4ffd-bbcc-4ee21befcaa6', 'Stripe', 'Failed'),
(103, 1683, 'UPI', '2025-05-08', 'e47be297-89ed-4a49-bed5-6525ed0fc739', 'PhonePe', 'Success'),
(81, 5092, 'Cash', '2025-05-13', '6aa58363-823d-438d-9f96-fc5b723b900e', 'None', 'Success'),
(73, 3746, 'Card', '2025-05-07', 'cd9b1d2d-2ad9-496c-87de-b3a4176193cc', 'Stripe', 'Success'),
(28, 3813, 'UPI', '2025-05-05', '2c3d5908-1ea9-4a9b-815a-e30fdd61fa56', 'PhonePe', 'Failed'),
(132, 5005, 'Cash', '2025-05-14', '69a3d449-7db6-4924-a00e-dc181214be70', 'None', 'Success'),
(150, 2645, 'Card', '2025-05-13', '482a27fc-1ec4-4ecd-9022-00afcc136771', 'Stripe', 'Failed'),
(56, 5445, 'UPI', '2025-05-17', '01ebd33d-aafa-4217-8fdd-74403f40bf9a', 'GooglePay', 'Failed'),
(45, 5195, 'Cash', '2025-05-15', '1df67b90-b2a7-4a15-afb1-3d9a1183406c', 'None', 'Success'),
(60, 2577, 'Card', '2025-05-19', 'c76a0896-d919-4f85-8737-cdcdd9568735', 'Razorpay', 'Success'),
(34, 1333, 'UPI', '2025-05-01', '74f39dc8-4d39-4c9f-a193-b23f934bffc2', 'GooglePay', 'Failed'),
(40, 2417, 'Cash', '2025-05-16', '06e168fc-339b-4a0f-bedb-32317c2df5f8', 'None', 'Success'),
(127, 2429, 'Card', '2025-05-20', '2be5989c-a3ac-4ae6-9609-08951de32a97', 'Razorpay', 'Failed'),
(101, 4039, 'UPI', '2025-05-10', 'b2ef07d6-de44-47d7-a61f-676d64798c1b', 'PhonePe', 'Success'),
(89, 1021, 'Cash', '2025-05-08', '31c3f17a-2963-47b9-be56-6ad1a4266080', 'None', 'Success'),
(82, 1645, 'Card', '2025-05-12', '17408075-1849-4164-8b7e-bfdf634f4578', 'Razorpay', 'Success'),
(138, 1849, 'UPI', '2025-05-05', 'ba0e5027-934a-454f-bbab-2502a0060061', 'PhonePe', 'Success'),
(43, 2747, 'Cash', '2025-05-15', 'a3b45afc-f9a8-4cc9-8438-216d3a2053f8', 'None', 'Success'),
(26, 4073, 'Card', '2025-05-13', '54654072-7f77-4f59-9bbb-f4f4953f2ff2', 'Stripe', 'Success'),
(116, 1376, 'UPI', '2025-05-20', '4ef6b150-d9f8-47ac-ab28-b722796b1623', 'GooglePay', 'Success'),
(81, 4392, 'Cash', '2025-05-10', '390165c1-3d69-432e-bc61-d9aecc303a1e', 'None', 'Success'),
(20, 1204, 'Card', '2025-05-04', '8067174a-0758-46ab-8138-ec5e744a1f8b', 'Razorpay', 'Success'),
(72, 5660, 'UPI', '2025-05-18', '5a9fcfee-bc96-4ade-a279-a40bb8c04bc6', 'GooglePay', 'Success'),
(67, 3594, 'Cash', '2025-05-06', 'cbe932d0-2e17-4a17-8c1a-42e607b47738', 'None', 'Success'),
(22, 1237, 'Card', '2025-05-19', 'c100b26f-46fc-4ec9-b396-40aa9431df9a', 'Razorpay', 'Failed'),
(46, 1044, 'UPI', '2025-05-10', 'f19e35bc-1a73-4a5d-bffb-4154cca16af9', 'Razorpay', 'Failed'),
(128, 4671, 'Cash', '2025-05-17', 'a4b74751-a3fe-4135-8358-09ce9604dfaa', 'None', 'Success'),
(73, 1002, 'Card', '2025-05-09', 'd47aa8b4-157a-43fb-8a9c-d5c7c8ebb700', 'Razorpay', 'Success'),
(142, 4660, 'UPI', '2025-05-04', 'bd99d1e9-97ea-489e-8c70-78b1a000b812', 'GooglePay', 'Success'),
(14, 4007, 'Cash', '2025-05-02', '58558b3d-1b76-4506-92f7-6f4e8419b3d5', 'None', 'Success'),
(76, 2079, 'Card', '2025-05-09', '45d684f8-641e-4007-95eb-b69f36c67168', 'Razorpay', 'Success'),
(134, 4892, 'UPI', '2025-05-08', 'e1b8ca8f-cce8-482f-a6a4-2e9c93aacd42', 'Razorpay', 'Failed'),
(29, 2294, 'Cash', '2025-05-14', 'bed688fc-17b0-453a-b5ea-8eef1bb92ec6', 'None', 'Success'),
(55, 4447, 'Card', '2025-05-02', '5a811020-af85-41a2-b0a0-f42262d1092a', 'Razorpay', 'Success'),
(42, 2887, 'UPI', '2025-05-15', '7be72cc2-d730-4b8b-953e-569b2fe2be8a', 'PhonePe', 'Failed'),
(118, 2100, 'Cash', '2025-05-05', 'a6fefa88-b8d2-4f5d-8dff-2ac76f34ab59', 'None', 'Success'),
(45, 3740, 'Card', '2025-05-15', '97512a32-988e-47e9-a70f-90876369b494', 'Razorpay', 'Success'),
(140, 3109, 'UPI', '2025-05-04', '7b5cc68f-7981-4c6c-a69f-74779324b17b', 'PhonePe', 'Failed');

select * from Payments;

INSERT INTO Beds(room_id, bed_number, status, bed_type, last_cleaned_date) VALUES
(1,1,'Available','Standard','2025-05-01'),
(1,2,'Occupied','Standard','2025-05-01'),
(1,3,'Available','Standard','2025-05-01'),

(2,1,'Occupied','Standard','2025-05-02'),
(2,2,'Available','Standard','2025-05-02'),
(2,3,'Occupied','Standard','2025-05-02'),

(3,1,'Available','Standard','2025-05-03'),
(3,2,'Occupied','Standard','2025-05-03'),
(3,3,'Available','Standard','2025-05-03'),

(4,1,'Occupied','Standard','2025-05-04'),
(4,2,'Available','Standard','2025-05-04'),
(4,3,'Occupied','Standard','2025-05-04'),

(5,1,'Available','Standard','2025-05-05'),
(5,2,'Occupied','Standard','2025-05-05'),
(5,3,'Available','Standard','2025-05-05'),

(6,1,'Occupied','Standard','2025-05-06'),
(6,2,'Available','Standard','2025-05-06'),
(6,3,'Occupied','Standard','2025-05-06'),

(7,1,'Available','Standard','2025-05-07'),
(7,2,'Occupied','Standard','2025-05-07'),
(7,3,'Available','Standard','2025-05-07'),

(8,1,'Occupied','Standard','2025-05-08'),
(8,2,'Available','Standard','2025-05-08'),
(8,3,'Occupied','Standard','2025-05-08'),

(9,1,'Available','Standard','2025-05-09'),
(9,2,'Occupied','Standard','2025-05-09'),
(9,3,'Available','Standard','2025-05-09'),

(10,1,'Occupied','Standard','2025-05-10'),
(10,2,'Available','Standard','2025-05-10'),
(10,3,'Occupied','Standard','2025-05-10'),

(11,1,'Available','Standard','2025-05-11'),
(11,2,'Occupied','Standard','2025-05-11'),
(11,3,'Available','Standard','2025-05-11'),

(12,1,'Occupied','Standard','2025-05-12'),
(12,2,'Available','Standard','2025-05-12'),
(12,3,'Occupied','Standard','2025-05-12'),

(13,1,'Available','Standard','2025-05-13'),
(13,2,'Occupied','Standard','2025-05-13'),
(13,3,'Available','Standard','2025-05-13'),

(14,1,'Occupied','Standard','2025-05-14'),
(14,2,'Available','Standard','2025-05-14'),
(14,3,'Occupied','Standard','2025-05-14'),

(15,1,'Available','Standard','2025-05-15'),
(15,2,'Occupied','Standard','2025-05-15'),
(15,3,'Available','Standard','2025-05-15'),

(16,1,'Occupied','Standard','2025-05-16'),
(16,2,'Available','Standard','2025-05-16'),
(16,3,'Occupied','Standard','2025-05-16'),

(17,1,'Available','Standard','2025-05-17'),
(17,2,'Occupied','Standard','2025-05-17'),
(17,3,'Available','Standard','2025-05-17'),

(18,1,'Occupied','Standard','2025-05-18'),
(18,2,'Available','Standard','2025-05-18'),
(18,3,'Occupied','Standard','2025-05-18'),

(19,1,'Available','Standard','2025-05-19'),
(19,2,'Occupied','Standard','2025-05-19'),
(19,3,'Available','Standard','2025-05-19'),

(20,1,'Occupied','Standard','2025-05-20'),
(20,2,'Available','Standard','2025-05-20'),
(20,3,'Occupied','Standard','2025-05-20');

select * from Beds;

INSERT INTO Medicines
(name, price, quantity, expiry_date, manufacturer, batch_number, supplier_name)
VALUES
('Paracetamol',50,100,'2026-01-10','Sun Pharma','B001','MediSupply'),
('Ibuprofen',80,120,'2026-02-15','Cipla','B002','HealthCare Distributors'),
('Aspirin',60,90,'2026-03-20','Dr Reddys','B003','Apollo Suppliers'),
('Metformin',120,150,'2026-04-25','Lupin','B004','MedPlus Supply'),
('Amoxicillin',200,75,'2026-05-30','Aurobindo Pharma','B005','City Medicals'),

('Azithromycin',180,95,'2026-06-12','Torrent Pharma','B006','MediSupply'),
('Cetirizine',40,130,'2026-07-18','Alkem Labs','B007','HealthCare Distributors'),
('Dolo 650',35,200,'2026-08-22','Micro Labs','B008','Apollo Suppliers'),
('Pantoprazole',90,110,'2026-09-28','Zydus Lifesciences','B009','MedPlus Supply'),
('Omeprazole',85,105,'2026-10-15','Glenmark','B010','City Medicals'),

('Atorvastatin',150,70,'2026-11-20','Biocon','B011','MediSupply'),
('Losartan',140,85,'2026-12-25','Mankind Pharma','B012','HealthCare Distributors'),
('Levocetirizine',55,160,'2027-01-11','Intas Pharma','B013','Apollo Suppliers'),
('Diclofenac',95,100,'2027-02-17','Pfizer','B014','MedPlus Supply'),
('Cough Syrup',75,90,'2027-03-23','Abbott','B015','City Medicals'),

('Vitamin C',45,170,'2027-04-29','Himalaya','B016','MediSupply'),
('Calcium Tablets',110,140,'2027-05-10','Bayer','B017','HealthCare Distributors'),
('Insulin',350,50,'2027-06-14','Novo Nordisk','B018','Apollo Suppliers'),
('ORS Powder',25,220,'2027-07-19','Dabur','B019','MedPlus Supply'),
('Antacid',65,130,'2027-08-24','Ranbaxy','B020','City Medicals'),

('Crocin',40,180,'2027-09-30','GSK','B021','MediSupply'),
('Benadryl',70,100,'2027-10-05','Johnson & Johnson','B022','HealthCare Distributors'),
('Zinc Tablets',55,145,'2027-11-11','Cadila Healthcare','B023','Apollo Suppliers'),
('Ranitidine',95,80,'2027-12-16','Sanofi','B024','MedPlus Supply'),
('Norfloxacin',125,75,'2028-01-21','Ipca Labs','B025','City Medicals'),

('Aceclofenac',105,115,'2028-02-26','Panacea Biotec','B026','MediSupply'),
('Doxycycline',135,90,'2028-03-30','Wockhardt','B027','HealthCare Distributors'),
('Hydroxychloroquine',160,65,'2028-04-12','Natco Pharma','B028','Apollo Suppliers'),
('Cefixime',175,85,'2028-05-18','Serum Institute','B029','MedPlus Supply'),
('Montelukast',88,125,'2028-06-23','Emcure Pharma','B030','City Medicals'),

('Rabeprazole',92,118,'2028-07-29','Alembic Pharma','B031','MediSupply'),
('Fluconazole',145,72,'2028-08-04','Glenmark','B032','HealthCare Distributors'),
('Ofloxacin',130,95,'2028-09-09','Cipla','B033','Apollo Suppliers'),
('Amlodipine',115,108,'2028-10-14','Sun Pharma','B034','MedPlus Supply'),
('Telmisartan',155,88,'2028-11-19','Lupin','B035','City Medicals'),

('Clopidogrel',165,76,'2028-12-24','Dr Reddys','B036','MediSupply'),
('Ferrous Sulphate',58,155,'2029-01-08','Abbott','B037','HealthCare Distributors'),
('Multivitamin',95,142,'2029-02-13','Himalaya','B038','Apollo Suppliers'),
('Amikacin',210,68,'2029-03-20','Pfizer','B039','MedPlus Supply'),
('Loperamide',48,175,'2029-04-25','Mankind Pharma','B040','City Medicals'),

('Salbutamol',125,97,'2029-05-30','Zydus Lifesciences','B041','MediSupply'),
('Prednisolone',145,82,'2029-06-05','Torrent Pharma','B042','HealthCare Distributors'),
('Warfarin',190,60,'2029-07-10','Biocon','B043','Apollo Suppliers'),
('Clarithromycin',175,79,'2029-08-15','Aurobindo Pharma','B044','MedPlus Supply'),
('Domperidone',85,135,'2029-09-20','Alkem Labs','B045','City Medicals'),

('Ketorolac',115,101,'2029-10-25','Micro Labs','B046','MediSupply'),
('Mefenamic Acid',98,120,'2029-11-30','Intas Pharma','B047','HealthCare Distributors'),
('Folic Acid',52,165,'2029-12-06','Bayer','B048','Apollo Suppliers'),
('Ceftriaxone',240,58,'2030-01-11','Sanofi','B049','MedPlus Supply'),
('Linezolid',320,45,'2030-02-16','Novo Nordisk','B050','City Medicals');

select * from Medicines;

INSERT INTO Appointment_Log (appointment_id, status_id) VALUES
(1,1),
(2,2),
(3,3),
(4,4),
(5,5),
(6,1),
(7,2),
(8,3),
(9,4),
(10,5),

(11,1),
(12,2),
(13,3),
(14,4),
(15,5),
(16,1),
(17,2),
(18,3),
(19,4),
(20,5),

(21,1),
(22,2),
(23,3),
(24,4),
(25,5),
(26,1),
(27,2),
(28,3),
(29,4),
(30,5),

(31,1),
(32,2),
(33,3),
(34,4),
(35,5),
(36,1),
(37,2),
(38,3),
(39,4),
(40,5),

(41,1),
(42,2),
(43,3),
(44,4),
(45,5),
(46,1),
(47,2),
(48,3),
(49,4),
(50,5),

(51,1),
(52,2),
(53,3),
(54,4),
(55,5),
(56,1),
(57,2),
(58,3),
(59,4),
(60,5),

(61,1),
(62,2),
(63,3),
(64,4),
(65,5),
(66,1),
(67,2),
(68,3),
(69,4),
(70,5),

(71,1),
(72,2),
(73,3),
(74,4),
(75,5),
(76,1),
(77,2),
(78,3),
(79,4),
(80,5),

(81,1),
(82,2),
(83,3),
(84,4),
(85,5),
(86,1),
(87,2),
(88,3),
(89,4),
(90,5),

(91,1),
(92,2),
(93,3),
(94,4),
(95,5),
(96,1),
(97,2),
(98,3),
(99,4),
(100,5),

(101,1),
(102,2),
(103,3),
(104,4),
(105,5),
(106,1),
(107,2),
(108,3),
(109,4),
(110,5),

(111,1),
(112,2),
(113,3),
(114,4),
(115,5),
(116,1),
(117,2),
(118,3),
(119,4),
(120,5),

(121,1),
(122,2),
(123,3),
(124,4),
(125,5),
(126,1),
(127,2),
(128,3),
(129,4),
(130,5),

(131,1),
(132,2),
(133,3),
(134,4),
(135,5),
(136,1),
(137,2),
(138,3),
(139,4),
(140,5),

(141,1),
(142,2),
(143,3),
(144,4),
(145,5),
(146,1),
(147,2),
(148,3),
(149,4),
(150,5),

(151,1),
(152,2),
(153,3),
(154,4),
(155,5),
(156,1),
(157,2),
(158,3),
(159,4),
(160,5),

(161,1),
(162,2),
(163,3),
(164,4),
(165,5),
(166,1),
(167,2),
(168,3),
(169,4),
(170,5),

(171,1),
(172,2),
(173,3),
(174,4),
(175,5),
(176,1),
(177,2),
(178,3),
(179,4),
(180,5),

(181,1),
(182,2),
(183,3),
(184,4),
(185,5),
(186,1),
(187,2),
(188,3),
(189,4),
(190,5),

(191,1),
(192,2),
(193,3),
(194,4),
(195,5),
(196,1),
(197,2),
(198,3),
(199,4),
(200,5),

(201,1),
(202,2),
(203,3),
(204,4),
(205,5),
(206,1),
(207,2),
(208,3),
(209,4),
(210,5),

(211,1),
(212,2),
(213,3),
(214,4),
(215,5),
(216,1),
(217,2),
(218,3),
(219,4),
(220,5),

(221,1),
(222,2),
(223,3),
(224,4),
(225,5),
(226,1),
(227,2),
(228,3),
(229,4),
(230,5),

(231,1),
(232,2),
(233,3),
(234,4),
(235,5),
(236,1),
(237,2),
(238,3),
(239,4),
(240,5),

(241,1),
(242,2),
(243,3),
(244,4),
(245,5),
(246,1),
(247,2),
(248,3),
(249,4),
(250,5),

(251,1),
(252,2),
(253,3),
(254,4),
(255,5),
(256,1),
(257,2),
(258,3),
(259,4),
(260,5),

(1,2),
(2,3),
(3,4),
(4,5),
(5,1),
(6,2),
(7,3),
(8,4),
(9,5),
(10,1),

(11,2),
(12,3),
(13,4),
(14,5),
(15,1),
(16,2),
(17,3),
(18,4),
(19,5),
(20,1),

(21,2),
(22,3),
(23,4),
(24,5),
(25,1),
(26,2),
(27,3),
(28,4),
(29,5),
(30,1),

(31,2),
(32,3),
(33,4),
(34,5),
(35,1),
(36,2),
(37,3),
(38,4),
(39,5),
(40,1);

select * from Appointment_Log;

INSERT INTO Users
(username,password,role,linked_id)
VALUES
('admin1','pass123','admin',NULL),
('doc1','pass123','doctor',1),
('staff1','pass123','staff',1);

select * from Users;

INSERT INTO Pharmacy_Sales 
    (patient_id, medicine_id, quantity, total_price, sale_date, discount, payment_mode, billed_by)
VALUES
    (23,  12, 3, 450,  '2025-05-01', 10, 'Cash', 7),
    (87,  5,  1, 820,  '2025-05-02', 0,  'Cash', 14),
    (112, 33, 2, 670,  '2025-05-02', 25, 'Cash', 3),
    (45,  19, 4, 310,  '2025-05-03', 15, 'Cash', 22),
    (9,   41, 1, 950,  '2025-05-03', 5,  'Cash', 8),
    (134, 7,  3, 180,  '2025-05-04', 0,  'Cash', 17),
    (67,  28, 2, 760,  '2025-05-04', 20, 'Cash', 1),
    (101, 15, 5, 430,  '2025-05-05', 10, 'Cash', 29),
    (38,  46, 1, 590,  '2025-05-05', 0,  'Cash', 11),
    (150, 3,  4, 870,  '2025-05-06', 30, 'Cash', 5),
    (72,  22, 2, 240,  '2025-05-06', 0,  'Cash', 18),
    (19,  37, 3, 710,  '2025-05-07', 15, 'Cash', 26),
    (88,  11, 1, 130,  '2025-05-07', 5,  'Cash', 9),
    (126, 49, 5, 990,  '2025-05-08', 0,  'Cash', 13),
    (54,  6,  2, 380,  '2025-05-08', 20, 'Cash', 2),
    (33,  44, 1, 550,  '2025-05-09', 10, 'Cash', 21),
    (99,  18, 3, 660,  '2025-05-09', 0,  'Cash', 16),
    (143, 29, 4, 920,  '2025-05-10', 25, 'Cash', 6),
    (11,  35, 2, 470,  '2025-05-10', 5,  'Cash', 28),
    (76,  8,  1, 210,  '2025-05-11', 0,  'Cash', 12),
    (49,  42, 3, 780,  '2025-05-11', 15, 'Cash', 4),
    (118, 14, 5, 340,  '2025-05-12', 10, 'Cash', 24),
    (62,  27, 2, 630,  '2025-05-12', 0,  'Cash', 19),
    (7,   50, 1, 890,  '2025-05-13', 20, 'Cash', 30),
    (135, 2,  4, 160,  '2025-05-13', 0,  'Cash', 10),
    (25,  39, 3, 520,  '2025-05-14', 5,  'Cash', 23),
    (93,  21, 2, 740,  '2025-05-14', 30, 'Cash', 15),
    (57,  10, 1, 410,  '2025-05-15', 0,  'Cash', 27),
    (140, 36, 5, 860,  '2025-05-15', 15, 'Cash', 7),
    (16,  47, 3, 290,  '2025-05-16', 10, 'Cash', 20),
    (84,  23, 2, 680,  '2025-05-16', 0,  'Cash', 3),
    (108, 4,  1, 530,  '2025-05-17', 5,  'Cash', 14),
    (41,  31, 4, 970,  '2025-05-17', 25, 'Cash', 8),
    (122, 16, 3, 350,  '2025-05-18', 0,  'Cash', 22),
    (3,   43, 2, 610,  '2025-05-18', 20, 'Cash', 1),
    (69,  9,  1, 830,  '2025-05-19', 0,  'Cash', 17),
    (147, 38, 5, 190,  '2025-05-19', 10, 'Cash', 29),
    (28,  25, 3, 720,  '2025-05-20', 15, 'Cash', 11),
    (95,  13, 2, 460,  '2025-05-20', 0,  'Cash', 5),
    (52,  48, 4, 900,  '2025-05-01', 30, 'Cash', 18),
    (131, 20, 1, 270,  '2025-05-02', 0,  'Cash', 26),
    (14,  32, 3, 640,  '2025-05-03', 5,  'Cash', 9),
    (78,  1,  2, 810,  '2025-05-04', 0,  'Cash', 13),
    (106, 40, 5, 390,  '2025-05-05', 15, 'Cash', 2),
    (37,  17, 1, 560,  '2025-05-06', 10, 'Cash', 21),
    (115, 45, 4, 730,  '2025-05-07', 0,  'Cash', 16),
    (60,  26, 3, 480,  '2025-05-08', 20, 'Cash', 6),
    (22,  34, 2, 850,  '2025-05-09', 5,  'Cash', 28),
    (89,  7,  1, 220,  '2025-05-10', 0,  'Cash', 12),
    (144, 30, 5, 690,  '2025-05-11', 25, 'Cash', 4),
    (31,  24, 3, 570,  '2025-05-12', 10, 'Cash', 19),
    (73,  41, 2, 430,  '2025-05-13', 0,  'Cash', 7),
    (117, 6,  4, 780,  '2025-05-14', 15, 'Cash', 25),
    (46,  33, 1, 320,  '2025-05-15', 5,  'Cash', 10),
    (102, 18, 3, 910,  '2025-05-16', 0,  'Cash', 3),
    (8,   47, 2, 650,  '2025-05-17', 20, 'Cash', 27),
    (138, 11, 5, 490,  '2025-05-18', 10, 'Cash', 15),
    (63,  29, 1, 370,  '2025-05-19', 0,  'Cash', 22),
    (29,  44, 4, 840,  '2025-05-20', 30, 'Cash', 6),
    (96,  3,  2, 260,  '2025-05-01', 5,  'Cash', 18),
    (55,  36, 3, 710,  '2025-05-02', 0,  'Cash', 1),
    (120, 22, 1, 580,  '2025-05-03', 15, 'Cash', 24),
    (42,  15, 5, 930,  '2025-05-04', 10, 'Cash', 9),
    (85,  48, 2, 410,  '2025-05-05', 0,  'Cash', 14),
    (13,  27, 4, 760,  '2025-05-06', 25, 'Cash', 30),
    (128, 9,  3, 330,  '2025-05-07', 5,  'Cash', 11),
    (70,  42, 1, 890,  '2025-05-08', 0,  'Cash', 20),
    (4,   16, 2, 620,  '2025-05-09', 20, 'Cash', 5),
    (148, 35, 5, 480,  '2025-05-10', 10, 'Cash', 17),
    (36,  50, 3, 750,  '2025-05-11', 0,  'Cash', 8),
    (110, 8,  1, 290,  '2025-05-12', 15, 'Cash', 23),
    (58,  23, 4, 870,  '2025-05-13', 5,  'Cash', 2),
    (24,  40, 2, 540,  '2025-05-14', 0,  'Cash', 16),
    (91,  13, 3, 690,  '2025-05-15', 30, 'Cash', 29),
    (139, 31, 1, 420,  '2025-05-16', 10, 'Cash', 4),
    (47,  4,  5, 960,  '2025-05-17', 0,  'Cash', 13),
    (103, 19, 2, 350,  '2025-05-18', 20, 'Cash', 26),
    (17,  46, 4, 810,  '2025-05-19', 5,  'Cash', 7),
    (80,  37, 3, 580,  '2025-05-20', 15, 'Cash', 21),
    (132, 10, 1, 240,  '2025-05-01', 0,  'Cash', 12),
    (5,   43, 2, 720,  '2025-05-02', 10, 'Cash', 28),
    (121, 26, 5, 900,  '2025-05-03', 25, 'Cash', 3),
    (64,  1,  3, 460,  '2025-05-04', 0,  'Cash', 19),
    (39,  38, 1, 630,  '2025-05-05', 5,  'Cash', 10),
    (107, 21, 4, 790,  '2025-05-06', 20, 'Cash', 24),
    (53,  14, 2, 510,  '2025-05-07', 0,  'Cash', 6),
    (145, 45, 3, 880,  '2025-05-08', 15, 'Cash', 15),
    (20,  32, 1, 370,  '2025-05-09', 10, 'Cash', 22),
    (82,  49, 5, 640,  '2025-05-10', 0,  'Cash', 1),
    (136, 17, 2, 920,  '2025-05-11', 30, 'Cash', 27),
    (26,  28, 4, 280,  '2025-05-12', 5,  'Cash', 9),
    (98,  5,  3, 750,  '2025-05-13', 0,  'Cash', 18),
    (44,  39, 1, 530,  '2025-05-14', 15, 'Cash', 5),
    (113, 24, 2, 690,  '2025-05-15', 10, 'Cash', 30),
    (6,   12, 5, 840,  '2025-05-16', 0,  'Cash', 11),
    (75,  30, 3, 400,  '2025-05-17', 20, 'Cash', 20),
    (129, 7,  1, 960,  '2025-05-18', 5,  'Cash', 8),
    (50,  41, 4, 320,  '2025-05-19', 0,  'Cash', 14),
    (119, 20, 2, 770,  '2025-05-20', 25, 'Cash', 25),
    (32,  34, 3, 610,  '2025-05-01', 10, 'Cash', 2),
    (90,  2,  1, 450,  '2025-05-02', 0,  'Cash', 16),
    (142, 47, 5, 830,  '2025-05-03', 15, 'Cash', 29),
    (18,  11, 2, 560,  '2025-05-04', 5,  'Cash', 7),
    (77,  36, 4, 990,  '2025-05-05', 0,  'Cash', 23),
    (40,  25, 3, 380,  '2025-05-06', 20, 'Cash', 4),
    (105, 43, 1, 720,  '2025-05-07', 10, 'Cash', 13),
    (61,  8,  2, 540,  '2025-05-08', 0,  'Cash', 26),
    (127, 33, 5, 870,  '2025-05-09', 30, 'Cash', 3),
    (15,  18, 3, 430,  '2025-05-10', 5,  'Cash', 17),
    (86,  46, 1, 660,  '2025-05-11', 0,  'Cash', 21),
    (149, 29, 4, 910,  '2025-05-12', 15, 'Cash', 10),
    (34,  14, 2, 270,  '2025-05-13', 10, 'Cash', 28),
    (100, 37, 3, 750,  '2025-05-14', 0,  'Cash', 6),
    (59,  6,  1, 590,  '2025-05-15', 20, 'Cash', 24),
    (123, 23, 5, 820,  '2025-05-16', 5,  'Cash', 12),
    (2,   40, 2, 480,  '2025-05-17', 0,  'Cash', 1),
    (92,  15, 4, 940,  '2025-05-18', 25, 'Cash', 19),
    (43,  50, 3, 360,  '2025-05-19', 10, 'Cash', 8),
    (116, 27, 1, 700,  '2025-05-20', 0,  'Cash', 22),
    (68,  4,  2, 550,  '2025-05-01', 15, 'Cash', 15),
    (137, 19, 5, 880,  '2025-05-02', 5,  'Cash', 5),
    (27,  32, 3, 420,  '2025-05-03', 0,  'Cash', 27),
    (81,  45, 1, 760,  '2025-05-04', 20, 'Cash', 30),
    (111, 10, 4, 310,  '2025-05-05', 10, 'Cash', 9),
    (48,  38, 2, 670,  '2025-05-06', 0,  'Cash', 18),
    (130, 21, 3, 530,  '2025-05-07', 30, 'Cash', 2),
    (10,  49, 1, 900,  '2025-05-08', 5,  'Cash', 16),
    (74,  3,  5, 740,  '2025-05-09', 15, 'Cash', 29),
    (146, 35, 2, 460,  '2025-05-10', 0,  'Cash', 11),
    (35,  16, 4, 810,  '2025-05-11', 10, 'Cash', 4),
    (97,  42, 3, 580,  '2025-05-12', 0,  'Cash', 23),
    (56,  9,  1, 930,  '2025-05-13', 20, 'Cash', 7),
    (124, 26, 2, 350,  '2025-05-14', 5,  'Cash', 14),
    (21,  44, 5, 680,  '2025-05-15', 0,  'Cash', 26),
    (83,  13, 3, 510,  '2025-05-16', 15, 'Cash', 3),
    (141, 30, 1, 860,  '2025-05-17', 10, 'Cash', 20),
    (30,  22, 4, 390,  '2025-05-18', 0,  'Cash', 12),
    (104, 48, 2, 730,  '2025-05-19', 25, 'Cash', 25),
    (66,  1,  3, 620,  '2025-05-20', 5,  'Cash', 6),
    (12,  39, 1, 970,  '2025-05-01', 0,  'Cash', 28),
    (79,  17, 5, 440,  '2025-05-02', 20, 'Cash', 10),
    (133, 34, 2, 780,  '2025-05-03', 10, 'Cash', 1),
    (51,  28, 4, 560,  '2025-05-04', 0,  'Cash', 17),
    (109, 5,  3, 890,  '2025-05-05', 15, 'Cash', 22),
    (65,  43, 1, 320,  '2025-05-06', 5,  'Cash', 8),
    (26,  11, 2, 650,  '2025-05-07', 0,  'Cash', 13),
    (94,  36, 5, 490,  '2025-05-08', 30, 'Cash', 21),
    (148, 24, 3, 840,  '2025-05-09', 10, 'Cash', 5),
    (37,  7,  1, 270,  '2025-05-10', 0,  'Cash', 24),
    (114, 40, 4, 720,  '2025-05-11', 20, 'Cash', 30),
    (71,  19, 2, 580,  '2025-05-12', 5,  'Cash', 9),
    (140, 46, 3, 950,  '2025-05-13', 0,  'Cash', 16),
    (23,  31, 1, 410,  '2025-05-14', 15, 'Cash', 27),
    (88,  14, 5, 760,  '2025-05-15', 10, 'Cash', 2),
    (45,  25, 2, 530,  '2025-05-16', 0,  'Cash', 19),
    (102, 42, 4, 880,  '2025-05-17', 25, 'Cash', 7),
    (57,  3,  3, 340,  '2025-05-18', 5,  'Cash', 15),
    (120, 37, 1, 690,  '2025-05-19', 0,  'Cash', 23),
    (9,   20, 2, 510,  '2025-05-20', 20, 'Cash', 4),
    (76,  47, 5, 830,  '2025-05-01', 10, 'Cash', 11),
    (134, 8,  3, 460,  '2025-05-02', 0,  'Cash', 18),
    (49,  33, 1, 920,  '2025-05-03', 15, 'Cash', 26),
    (112, 22, 4, 370,  '2025-05-04', 5,  'Cash', 3),
    (33,  49, 2, 640,  '2025-05-05', 0,  'Cash', 29),
    (95,  15, 3, 790,  '2025-05-06', 30, 'Cash', 6),
    (19,  44, 1, 550,  '2025-05-07', 10, 'Cash', 20),
    (143, 6,  5, 870,  '2025-05-08', 0,  'Cash', 1),
    (62,  27, 2, 430,  '2025-05-09', 20, 'Cash', 14),
    (7,   35, 4, 960,  '2025-05-10', 5,  'Cash', 28),
    (125, 10, 3, 290,  '2025-05-11', 0,  'Cash', 12),
    (54,  41, 1, 710,  '2025-05-12', 15, 'Cash', 22),
    (86,  18, 2, 540,  '2025-05-13', 10, 'Cash', 5),
    (138, 29, 5, 880,  '2025-05-14', 0,  'Cash', 17),
    (14,  50, 3, 420,  '2025-05-15', 25, 'Cash', 8),
    (72,  4,  1, 760,  '2025-05-16', 5,  'Cash', 30),
    (106, 23, 4, 610,  '2025-05-17', 0,  'Cash', 13),
    (41,  38, 2, 940,  '2025-05-18', 20, 'Cash', 24),
    (150, 12, 3, 380,  '2025-05-19', 10, 'Cash', 10),
    (28,  45, 1, 720,  '2025-05-20', 0,  'Cash', 2),
    (99,  16, 5, 560,  '2025-05-01', 15, 'Cash', 21),
    (67,  39, 2, 830,  '2025-05-02', 5,  'Cash', 16),
    (118, 2,  4, 490,  '2025-05-03', 0,  'Cash', 29),
    (3,   30, 3, 750,  '2025-05-04', 30, 'Cash', 7),
    (84,  21, 1, 320,  '2025-05-05', 10, 'Cash', 23),
    (131, 48, 2, 680,  '2025-05-06', 0,  'Cash', 4),
    (46,  9,  5, 910,  '2025-05-07', 20, 'Cash', 11),
    (108, 34, 3, 570,  '2025-05-08', 5,  'Cash', 26),
    (22,  43, 1, 840,  '2025-05-09', 0,  'Cash', 9),
    (91,  17, 4, 400,  '2025-05-10', 15, 'Cash', 19),
    (55,  26, 2, 730,  '2025-05-11', 10, 'Cash', 3),
    (126, 5,  3, 590,  '2025-05-12', 0,  'Cash', 27),
    (69,  32, 1, 860,  '2025-05-13', 25, 'Cash', 15),
    (16,  13, 5, 470,  '2025-05-14', 5,  'Cash', 6),
    (103, 28, 2, 920,  '2025-05-15', 0,  'Cash', 20),
    (38,  40, 4, 350,  '2025-05-16', 20, 'Cash', 25),
    (147, 7,  3, 680,  '2025-05-17', 10, 'Cash', 1),
    (80,  46, 1, 540,  '2025-05-18', 0,  'Cash', 18),
    (25,  19, 2, 790,  '2025-05-19', 15, 'Cash', 22),
    (113, 36, 5, 430,  '2025-05-20', 5,  'Cash', 8),
    (60,  11, 3, 970,  '2025-05-01', 0,  'Cash', 14),
    (136, 24, 1, 310,  '2025-05-02', 30, 'Cash', 28),
    (47,  42, 4, 660,  '2025-05-03', 10, 'Cash', 2),
    (115, 15, 2, 820,  '2025-05-04', 0,  'Cash', 17),
    (73,  33, 3, 580,  '2025-05-05', 20, 'Cash', 30),
    (8,   20, 1, 450,  '2025-05-06', 5,  'Cash', 12),
    (128, 47, 5, 900,  '2025-05-07', 0,  'Cash', 5),
    (52,  6,  2, 740,  '2025-05-08', 15, 'Cash', 21),
    (97,  37, 4, 360,  '2025-05-09', 10, 'Cash', 10),
    (31,  14, 3, 810,  '2025-05-10', 0,  'Cash', 24),
    (144, 29, 1, 620,  '2025-05-11', 25, 'Cash', 7),
    (64,  1,  2, 490,  '2025-05-12', 5,  'Cash', 16),
    (18,  44, 5, 870,  '2025-05-13', 0,  'Cash', 29),
    (105, 22, 3, 530,  '2025-05-14', 20, 'Cash', 3),
    (42,  35, 1, 760,  '2025-05-15', 10, 'Cash', 13),
    (119, 8,  4, 440,  '2025-05-16', 0,  'Cash', 26),
    (77,  31, 2, 690,  '2025-05-17', 15, 'Cash', 9),
    (139, 50, 3, 580,  '2025-05-18', 5,  'Cash', 22),
    (29,  3,  1, 950,  '2025-05-19', 0,  'Cash', 6),
    (93,  18, 5, 370,  '2025-05-20', 30, 'Cash', 20),
    (58,  41, 2, 720,  '2025-05-01', 10, 'Cash', 4),
    (122, 26, 4, 850,  '2025-05-02', 0,  'Cash', 11),
    (5,   9,  3, 510,  '2025-05-03', 20, 'Cash', 25),
    (81,  43, 1, 640,  '2025-05-04', 5,  'Cash', 1),
    (149, 16, 2, 780,  '2025-05-05', 0,  'Cash', 18),
    (36,  25, 5, 420,  '2025-05-06', 15, 'Cash', 27),
    (110, 38, 3, 930,  '2025-05-07', 10, 'Cash', 8),
    (66,  4,  1, 280,  '2025-05-08', 0,  'Cash', 23),
    (127, 47, 4, 750,  '2025-05-09', 25, 'Cash', 15),
    (44,  12, 2, 560,  '2025-05-10', 5,  'Cash', 19),
    (100, 30, 3, 890,  '2025-05-11', 0,  'Cash', 2),
    (15,  23, 1, 470,  '2025-05-12', 20, 'Cash', 30),
    (89,  39, 5, 810,  '2025-05-13', 10, 'Cash', 14),
    (132, 10, 2, 330,  '2025-05-14', 0,  'Cash', 7),
    (53,  45, 4, 970,  '2025-05-15', 15, 'Cash', 21),
    (117, 21, 3, 600,  '2025-05-16', 5,  'Cash', 10),
    (74,  34, 1, 840,  '2025-05-17', 0,  'Cash', 28),
    (11,  49, 2, 390,  '2025-05-18', 30, 'Cash', 5),
    (142, 7,  5, 720,  '2025-05-19', 10, 'Cash', 16),
    (39,  28, 3, 550,  '2025-05-20', 0,  'Cash', 29);
    
    update Pharmacy_Sales
    set payment_mode="Online"
    where sale_id=107 and sale_id=122;
    
    select * from Pharmacy_Sales;

-- total aha yethana table iruku nu paaka
SELECT COUNT(*) AS total_tables
FROM information_schema.tables
WHERE table_schema = 'hms';

SELECT COUNT(*) AS tables_with_data
FROM information_schema.tables
WHERE table_schema = 'hms'
AND table_rows > 0;


INSERT INTO Medical_Records (patient_id, description, file_path, record_type, uploaded_by) VALUES
(2,'Medical Record 1','/records/file1.pdf','X-Ray',2),
(3,'Medical Record 2','/records/file2.pdf','Scan',3),
(4,'Medical Record 3','/records/file3.pdf','Prescription',4),
(5,'Medical Record 4','/records/file4.pdf','Blood Test',5),
(6,'Medical Record 5','/records/file5.pdf','X-Ray',6),
(7,'Medical Record 6','/records/file6.pdf','Scan',7),
(8,'Medical Record 7','/records/file7.pdf','Prescription',8),
(9,'Medical Record 8','/records/file8.pdf','Blood Test',9),
(10,'Medical Record 9','/records/file9.pdf','X-Ray',10),
(11,'Medical Record 10','/records/file10.pdf','Scan',11),
(12,'Medical Record 11','/records/file11.pdf','Prescription',12),
(13,'Medical Record 12','/records/file12.pdf','Blood Test',13),
(14,'Medical Record 13','/records/file13.pdf','X-Ray',14),
(15,'Medical Record 14','/records/file14.pdf','Scan',15),
(16,'Medical Record 15','/records/file15.pdf','Prescription',16),
(17,'Medical Record 16','/records/file16.pdf','Blood Test',17),
(18,'Medical Record 17','/records/file17.pdf','X-Ray',18),
(19,'Medical Record 18','/records/file18.pdf','Scan',19),
(20,'Medical Record 19','/records/file19.pdf','Prescription',20),
(21,'Medical Record 20','/records/file20.pdf','Blood Test',21),
(22,'Medical Record 21','/records/file21.pdf','X-Ray',22),
(23,'Medical Record 22','/records/file22.pdf','Scan',23),
(24,'Medical Record 23','/records/file23.pdf','Prescription',24),
(25,'Medical Record 24','/records/file24.pdf','Blood Test',25),
(26,'Medical Record 25','/records/file25.pdf','X-Ray',26),
(27,'Medical Record 26','/records/file26.pdf','Scan',27),
(28,'Medical Record 27','/records/file27.pdf','Prescription',28),
(29,'Medical Record 28','/records/file28.pdf','Blood Test',29),
(30,'Medical Record 29','/records/file29.pdf','X-Ray',30),
(31,'Medical Record 30','/records/file30.pdf','Scan',31),
(32,'Medical Record 31','/records/file31.pdf','Prescription',32),
(33,'Medical Record 32','/records/file32.pdf','Blood Test',33),
(34,'Medical Record 33','/records/file33.pdf','X-Ray',34),
(35,'Medical Record 34','/records/file34.pdf','Scan',35),
(36,'Medical Record 35','/records/file35.pdf','Prescription',36),
(37,'Medical Record 36','/records/file36.pdf','Blood Test',37),
(38,'Medical Record 37','/records/file37.pdf','X-Ray',38),
(39,'Medical Record 38','/records/file38.pdf','Scan',39),
(40,'Medical Record 39','/records/file39.pdf','Prescription',40),
(41,'Medical Record 40','/records/file40.pdf','Blood Test',41),
(42,'Medical Record 41','/records/file41.pdf','X-Ray',42),
(43,'Medical Record 42','/records/file42.pdf','Scan',43),
(44,'Medical Record 43','/records/file43.pdf','Prescription',44),
(45,'Medical Record 44','/records/file44.pdf','Blood Test',45),
(46,'Medical Record 45','/records/file45.pdf','X-Ray',46),
(47,'Medical Record 46','/records/file46.pdf','Scan',47),
(48,'Medical Record 47','/records/file47.pdf','Prescription',48),
(49,'Medical Record 48','/records/file48.pdf','Blood Test',49),
(50,'Medical Record 49','/records/file49.pdf','X-Ray',50),
(51,'Medical Record 50','/records/file50.pdf','Scan',1),
(52,'Medical Record 51','/records/file51.pdf','Prescription',2),
(53,'Medical Record 52','/records/file52.pdf','Blood Test',3),
(54,'Medical Record 53','/records/file53.pdf','X-Ray',4),
(55,'Medical Record 54','/records/file54.pdf','Scan',5),
(56,'Medical Record 55','/records/file55.pdf','Prescription',6),
(57,'Medical Record 56','/records/file56.pdf','Blood Test',7),
(58,'Medical Record 57','/records/file57.pdf','X-Ray',8),
(59,'Medical Record 58','/records/file58.pdf','Scan',9),
(60,'Medical Record 59','/records/file59.pdf','Prescription',10),
(61,'Medical Record 60','/records/file60.pdf','Blood Test',11),
(62,'Medical Record 61','/records/file61.pdf','X-Ray',12),
(63,'Medical Record 62','/records/file62.pdf','Scan',13),
(64,'Medical Record 63','/records/file63.pdf','Prescription',14),
(65,'Medical Record 64','/records/file64.pdf','Blood Test',15),
(66,'Medical Record 65','/records/file65.pdf','X-Ray',16),
(67,'Medical Record 66','/records/file66.pdf','Scan',17),
(68,'Medical Record 67','/records/file67.pdf','Prescription',18),
(69,'Medical Record 68','/records/file68.pdf','Blood Test',19),
(70,'Medical Record 69','/records/file69.pdf','X-Ray',20),
(71,'Medical Record 70','/records/file70.pdf','Scan',21),
(72,'Medical Record 71','/records/file71.pdf','Prescription',22),
(73,'Medical Record 72','/records/file72.pdf','Blood Test',23),
(74,'Medical Record 73','/records/file73.pdf','X-Ray',24),
(75,'Medical Record 74','/records/file74.pdf','Scan',25),
(76,'Medical Record 75','/records/file75.pdf','Prescription',26),
(77,'Medical Record 76','/records/file76.pdf','Blood Test',27),
(78,'Medical Record 77','/records/file77.pdf','X-Ray',28),
(79,'Medical Record 78','/records/file78.pdf','Scan',29),
(80,'Medical Record 79','/records/file79.pdf','Prescription',30),
(81,'Medical Record 80','/records/file80.pdf','Blood Test',31),
(82,'Medical Record 81','/records/file81.pdf','X-Ray',32),
(83,'Medical Record 82','/records/file82.pdf','Scan',33),
(84,'Medical Record 83','/records/file83.pdf','Prescription',34),
(85,'Medical Record 84','/records/file84.pdf','Blood Test',35),
(86,'Medical Record 85','/records/file85.pdf','X-Ray',36),
(87,'Medical Record 86','/records/file86.pdf','Scan',37),
(88,'Medical Record 87','/records/file87.pdf','Prescription',38),
(89,'Medical Record 88','/records/file88.pdf','Blood Test',39),
(90,'Medical Record 89','/records/file89.pdf','X-Ray',40),
(91,'Medical Record 90','/records/file90.pdf','Scan',41),
(92,'Medical Record 91','/records/file91.pdf','Prescription',42),
(93,'Medical Record 92','/records/file92.pdf','Blood Test',43),
(94,'Medical Record 93','/records/file93.pdf','X-Ray',44),
(95,'Medical Record 94','/records/file94.pdf','Scan',45),
(96,'Medical Record 95','/records/file95.pdf','Prescription',46),
(97,'Medical Record 96','/records/file96.pdf','Blood Test',47),
(98,'Medical Record 97','/records/file97.pdf','X-Ray',48),
(99,'Medical Record 98','/records/file98.pdf','Scan',49),
(100,'Medical Record 99','/records/file99.pdf','Prescription',50),
(101,'Medical Record 100','/records/file100.pdf','Blood Test',1),
(102,'Medical Record 101','/records/file101.pdf','X-Ray',2),
(103,'Medical Record 102','/records/file102.pdf','Scan',3),
(104,'Medical Record 103','/records/file103.pdf','Prescription',4),
(105,'Medical Record 104','/records/file104.pdf','Blood Test',5),
(106,'Medical Record 105','/records/file105.pdf','X-Ray',6),
(107,'Medical Record 106','/records/file106.pdf','Scan',7),
(108,'Medical Record 107','/records/file107.pdf','Prescription',8),
(109,'Medical Record 108','/records/file108.pdf','Blood Test',9),
(110,'Medical Record 109','/records/file109.pdf','X-Ray',10),
(111,'Medical Record 110','/records/file110.pdf','Scan',11),
(112,'Medical Record 111','/records/file111.pdf','Prescription',12),
(113,'Medical Record 112','/records/file112.pdf','Blood Test',13),
(114,'Medical Record 113','/records/file113.pdf','X-Ray',14),
(115,'Medical Record 114','/records/file114.pdf','Scan',15),
(116,'Medical Record 115','/records/file115.pdf','Prescription',16),
(117,'Medical Record 116','/records/file116.pdf','Blood Test',17),
(118,'Medical Record 117','/records/file117.pdf','X-Ray',18),
(119,'Medical Record 118','/records/file118.pdf','Scan',19),
(120,'Medical Record 119','/records/file119.pdf','Prescription',20),
(121,'Medical Record 120','/records/file120.pdf','Blood Test',21),
(122,'Medical Record 121','/records/file121.pdf','X-Ray',22),
(123,'Medical Record 122','/records/file122.pdf','Scan',23),
(124,'Medical Record 123','/records/file123.pdf','Prescription',24),
(125,'Medical Record 124','/records/file124.pdf','Blood Test',25),
(126,'Medical Record 125','/records/file125.pdf','X-Ray',26),
(127,'Medical Record 126','/records/file126.pdf','Scan',27),
(128,'Medical Record 127','/records/file127.pdf','Prescription',28),
(129,'Medical Record 128','/records/file128.pdf','Blood Test',29),
(130,'Medical Record 129','/records/file129.pdf','X-Ray',30),
(131,'Medical Record 130','/records/file130.pdf','Scan',31),
(132,'Medical Record 131','/records/file131.pdf','Prescription',32),
(133,'Medical Record 132','/records/file132.pdf','Blood Test',33),
(134,'Medical Record 133','/records/file133.pdf','X-Ray',34),
(135,'Medical Record 134','/records/file134.pdf','Scan',35),
(136,'Medical Record 135','/records/file135.pdf','Prescription',36),
(137,'Medical Record 136','/records/file136.pdf','Blood Test',37),
(138,'Medical Record 137','/records/file137.pdf','X-Ray',38),
(139,'Medical Record 138','/records/file138.pdf','Scan',39),
(140,'Medical Record 139','/records/file139.pdf','Prescription',40),
(141,'Medical Record 140','/records/file140.pdf','Blood Test',41),
(142,'Medical Record 141','/records/file141.pdf','X-Ray',42),
(143,'Medical Record 142','/records/file142.pdf','Scan',43),
(144,'Medical Record 143','/records/file143.pdf','Prescription',44),
(145,'Medical Record 144','/records/file144.pdf','Blood Test',45),
(146,'Medical Record 145','/records/file145.pdf','X-Ray',46),
(147,'Medical Record 146','/records/file146.pdf','Scan',47),
(148,'Medical Record 147','/records/file147.pdf','Prescription',48),
(149,'Medical Record 148','/records/file148.pdf','Blood Test',49),
(150,'Medical Record 149','/records/file149.pdf','X-Ray',50),
(1,'Medical Record 150','/records/file150.pdf','Scan',1),
(2,'Medical Record 151','/records/file151.pdf','Prescription',2),
(3,'Medical Record 152','/records/file152.pdf','Blood Test',3),
(4,'Medical Record 153','/records/file153.pdf','X-Ray',4),
(5,'Medical Record 154','/records/file154.pdf','Scan',5),
(6,'Medical Record 155','/records/file155.pdf','Prescription',6),
(7,'Medical Record 156','/records/file156.pdf','Blood Test',7),
(8,'Medical Record 157','/records/file157.pdf','X-Ray',8),
(9,'Medical Record 158','/records/file158.pdf','Scan',9),
(10,'Medical Record 159','/records/file159.pdf','Prescription',10),
(11,'Medical Record 160','/records/file160.pdf','Blood Test',11),
(12,'Medical Record 161','/records/file161.pdf','X-Ray',12),
(13,'Medical Record 162','/records/file162.pdf','Scan',13),
(14,'Medical Record 163','/records/file163.pdf','Prescription',14),
(15,'Medical Record 164','/records/file164.pdf','Blood Test',15),
(16,'Medical Record 165','/records/file165.pdf','X-Ray',16),
(17,'Medical Record 166','/records/file166.pdf','Scan',17),
(18,'Medical Record 167','/records/file167.pdf','Prescription',18),
(19,'Medical Record 168','/records/file168.pdf','Blood Test',19),
(20,'Medical Record 169','/records/file169.pdf','X-Ray',20),
(21,'Medical Record 170','/records/file170.pdf','Scan',21),
(22,'Medical Record 171','/records/file171.pdf','Prescription',22),
(23,'Medical Record 172','/records/file172.pdf','Blood Test',23),
(24,'Medical Record 173','/records/file173.pdf','X-Ray',24),
(25,'Medical Record 174','/records/file174.pdf','Scan',25),
(26,'Medical Record 175','/records/file175.pdf','Prescription',26),
(27,'Medical Record 176','/records/file176.pdf','Blood Test',27),
(28,'Medical Record 177','/records/file177.pdf','X-Ray',28),
(29,'Medical Record 178','/records/file178.pdf','Scan',29),
(30,'Medical Record 179','/records/file179.pdf','Prescription',30),
(31,'Medical Record 180','/records/file180.pdf','Blood Test',31),
(32,'Medical Record 181','/records/file181.pdf','X-Ray',32),
(33,'Medical Record 182','/records/file182.pdf','Scan',33),
(34,'Medical Record 183','/records/file183.pdf','Prescription',34),
(35,'Medical Record 184','/records/file184.pdf','Blood Test',35),
(36,'Medical Record 185','/records/file185.pdf','X-Ray',36),
(37,'Medical Record 186','/records/file186.pdf','Scan',37),
(38,'Medical Record 187','/records/file187.pdf','Prescription',38),
(39,'Medical Record 188','/records/file188.pdf','Blood Test',39),
(40,'Medical Record 189','/records/file189.pdf','X-Ray',40),
(41,'Medical Record 190','/records/file190.pdf','Scan',41),
(42,'Medical Record 191','/records/file191.pdf','Prescription',42),
(43,'Medical Record 192','/records/file192.pdf','Blood Test',43),
(44,'Medical Record 193','/records/file193.pdf','X-Ray',44),
(45,'Medical Record 194','/records/file194.pdf','Scan',45),
(46,'Medical Record 195','/records/file195.pdf','Prescription',46),
(47,'Medical Record 196','/records/file196.pdf','Blood Test',47),
(48,'Medical Record 197','/records/file197.pdf','X-Ray',48),
(49,'Medical Record 198','/records/file198.pdf','Scan',49),
(50,'Medical Record 199','/records/file199.pdf','Prescription',50),
(51,'Medical Record 200','/records/file200.pdf','Blood Test',1);

select * from  Medical_Records;


SELECT COUNT(*) FROM Staff;

SET FOREIGN_KEY_CHECKS = 0;

INSERT INTO Medical_Records (patient_id, description, file_path, record_type, uploaded_by) VALUES
(45, 'Medical record 234', '/records/file_234.pdf', 'X-Ray', 12),
(112, 'Medical record 567', '/records/file_567.pdf', 'Blood Test', 34),
(78, 'Medical record 890', '/records/file_890.pdf', 'Scan', 5),
(23, 'Medical record 123', '/records/file_123.pdf', 'Prescription', 47),
(134, 'Medical record 456', '/records/file_456.pdf', 'X-Ray', 19),
(67, 'Medical record 789', '/records/file_789.pdf', 'Blood Test', 28),
(89, 'Medical record 321', '/records/file_321.pdf', 'Scan', 41),
(12, 'Medical record 654', '/records/file_654.pdf', 'Prescription', 7),
(145, 'Medical record 987', '/records/file_987.pdf', 'X-Ray', 33),
(56, 'Medical record 147', '/records/file_147.pdf', 'Blood Test', 16),
(99, 'Medical record 258', '/records/file_258.pdf', 'Scan', 22),
(33, 'Medical record 369', '/records/file_369.pdf', 'Prescription', 49),
(121, 'Medical record 741', '/records/file_741.pdf', 'X-Ray', 8),
(74, 'Medical record 852', '/records/file_852.pdf', 'Blood Test', 37),
(18, 'Medical record 963', '/records/file_963.pdf', 'Scan', 14),
(143, 'Medical record 159', '/records/file_159.pdf', 'Prescription', 26),
(61, 'Medical record 357', '/records/file_357.pdf', 'X-Ray', 43),
(87, 'Medical record 486', '/records/file_486.pdf', 'Blood Test', 11),
(29, 'Medical record 573', '/records/file_573.pdf', 'Scan', 38),
(108, 'Medical record 684', '/records/file_684.pdf', 'Prescription', 3),
(52, 'Medical record 795', '/records/file_795.pdf', 'X-Ray', 50),
(116, 'Medical record 816', '/records/file_816.pdf', 'Blood Test', 21),
(41, 'Medical record 927', '/records/file_927.pdf', 'Scan', 44),
(93, 'Medical record 138', '/records/file_138.pdf', 'Prescription', 17),
(7,  'Medical record 249', '/records/file_249.pdf', 'X-Ray', 32),
(128, 'Medical record 351', '/records/file_351.pdf', 'Blood Test', 6),
(65, 'Medical record 462', '/records/file_462.pdf', 'Scan', 39),
(82, 'Medical record 513', '/records/file_513.pdf', 'Prescription', 24),
(37, 'Medical record 624', '/records/file_624.pdf', 'X-Ray', 48),
(149, 'Medical record 735', '/records/file_735.pdf', 'Blood Test', 13),
(14, 'Medical record 846', '/records/file_846.pdf', 'Scan', 29),
(103, 'Medical record 957', '/records/file_957.pdf', 'Prescription', 42),
(58, 'Medical record 168', '/records/file_168.pdf', 'X-Ray', 9),
(125, 'Medical record 279', '/records/file_279.pdf', 'Blood Test', 36),
(72, 'Medical record 381', '/records/file_381.pdf', 'Scan', 18),
(46, 'Medical record 492', '/records/file_492.pdf', 'Prescription', 45),
(138, 'Medical record 513', '/records/file_503.pdf', 'X-Ray', 27),
(91, 'Medical record 624', '/records/file_614.pdf', 'Blood Test', 4),
(25, 'Medical record 735', '/records/file_725.pdf', 'Scan', 40),
(117, 'Medical record 846', '/records/file_836.pdf', 'Prescription', 15),
(63, 'Medical record 957', '/records/file_947.pdf', 'X-Ray', 31),
(84, 'Medical record 168', '/records/file_158.pdf', 'Blood Test', 46),
(31, 'Medical record 279', '/records/file_269.pdf', 'Scan', 10),
(106, 'Medical record 381', '/records/file_371.pdf', 'Prescription', 23),
(49, 'Medical record 492', '/records/file_482.pdf', 'X-Ray', 35),
(122, 'Medical record 513', '/records/file_503.pdf', 'Blood Test', 2),
(76, 'Medical record 624', '/records/file_614.pdf', 'Scan', 48),
(19, 'Medical record 735', '/records/file_725.pdf', 'Prescription', 20),
(141, 'Medical record 846', '/records/file_836.pdf', 'X-Ray', 43),
(55, 'Medical record 957', '/records/file_947.pdf', 'Blood Test', 7),
(98, 'Medical record 162', '/records/file_162.pdf', 'Scan', 30),
(34, 'Medical record 273', '/records/file_273.pdf', 'Prescription', 16),
(119, 'Medical record 384', '/records/file_384.pdf', 'X-Ray', 41),
(71, 'Medical record 495', '/records/file_495.pdf', 'Blood Test', 25),
(43, 'Medical record 516', '/records/file_516.pdf', 'Scan', 49),
(135, 'Medical record 627', '/records/file_627.pdf', 'Prescription', 11),
(68, 'Medical record 738', '/records/file_738.pdf', 'X-Ray', 37),
(88, 'Medical record 849', '/records/file_849.pdf', 'Blood Test', 14),
(26, 'Medical record 951', '/records/file_951.pdf', 'Scan', 42),
(111, 'Medical record 162', '/records/file_172.pdf', 'Prescription', 8),
(57, 'Medical record 273', '/records/file_283.pdf', 'X-Ray', 33),
(124, 'Medical record 384', '/records/file_394.pdf', 'Blood Test', 19),
(73, 'Medical record 495', '/records/file_495.pdf', 'Scan', 44),
(40, 'Medical record 516', '/records/file_526.pdf', 'Prescription', 6),
(148, 'Medical record 627', '/records/file_637.pdf', 'X-Ray', 28),
(15, 'Medical record 738', '/records/file_748.pdf', 'Blood Test', 47),
(104, 'Medical record 849', '/records/file_859.pdf', 'Scan', 13),
(59, 'Medical record 951', '/records/file_961.pdf', 'Prescription', 38),
(127, 'Medical record 172', '/records/file_182.pdf', 'X-Ray', 22),
(75, 'Medical record 283', '/records/file_293.pdf', 'Blood Test', 45),
(38, 'Medical record 394', '/records/file_404.pdf', 'Scan', 5),
(142, 'Medical record 515', '/records/file_525.pdf', 'Prescription', 31),
(62, 'Medical record 626', '/records/file_636.pdf', 'X-Ray', 17),
(85, 'Medical record 737', '/records/file_747.pdf', 'Blood Test', 40),
(30, 'Medical record 848', '/records/file_858.pdf', 'Scan', 9),
(107, 'Medical record 959', '/records/file_969.pdf', 'Prescription', 26),
(51, 'Medical record 171', '/records/file_181.pdf', 'X-Ray', 50),
(118, 'Medical record 282', '/records/file_292.pdf', 'Blood Test', 34),
(77, 'Medical record 393', '/records/file_403.pdf', 'Scan', 21),
(44, 'Medical record 514', '/records/file_524.pdf', 'Prescription', 46),
(136, 'Medical record 625', '/records/file_635.pdf', 'X-Ray', 12),
(69, 'Medical record 736', '/records/file_746.pdf', 'Blood Test', 39),
(86, 'Medical record 847', '/records/file_857.pdf', 'Scan', 3),
(27, 'Medical record 958', '/records/file_968.pdf', 'Prescription', 36),
(113, 'Medical record 171', '/records/file_181.pdf', 'X-Ray', 18),
(60, 'Medical record 282', '/records/file_292.pdf', 'Blood Test', 43),
(126, 'Medical record 393', '/records/file_403.pdf', 'Scan', 27),
(79, 'Medical record 514', '/records/file_524.pdf', 'Prescription', 4),
(42, 'Medical record 625', '/records/file_635.pdf', 'X-Ray', 20),
(150, 'Medical record 736', '/records/file_746.pdf', 'Blood Test', 35),
(16, 'Medical record 847', '/records/file_857.pdf', 'Scan', 10),
(105, 'Medical record 958', '/records/file_968.pdf', 'Prescription', 48),
(53, 'Medical record 163', '/records/file_173.pdf', 'X-Ray', 23),
(120, 'Medical record 274', '/records/file_284.pdf', 'Blood Test', 15),
(80, 'Medical record 385', '/records/file_395.pdf', 'Scan', 32),
(47, 'Medical record 496', '/records/file_506.pdf', 'Prescription', 7),
(139, 'Medical record 517', '/records/file_527.pdf', 'X-Ray', 44),
(66, 'Medical record 628', '/records/file_638.pdf', 'Blood Test', 29),
(90, 'Medical record 739', '/records/file_749.pdf', 'Scan', 16),
(28, 'Medical record 841', '/records/file_851.pdf', 'Prescription', 41);

SET FOREIGN_KEY_CHECKS = 1;

select * from Medical_Records;

SET FOREIGN_KEY_CHECKS = 0;



INSERT INTO Insurance_Claims (insurance_id, bill_id, claim_amount, status, approval_date, rejection_reason) VALUES
(12,  45,  15234.50, 'Approved',  '2025-01-15', 'Not Applicable'),
(87,  123, 42100.75, 'Rejected',  '2025-02-03', 'Policy Expired'),
(34,  67,  8750.00,  'Pending',   NULL,          'Not Applicable'),
(56,  189, 31500.25, 'Approved',  '2025-03-12', 'Not Applicable'),
(91,  34,  19800.00, 'Rejected',  '2025-01-28', 'Incomplete Documents'),
(23,  156, 5600.50,  'Pending',   NULL,          'Not Applicable'),
(78,  78,  47200.00, 'Approved',  '2025-04-05', 'Not Applicable'),
(45,  112, 12300.75, 'Rejected',  '2025-02-19', 'Policy Expired'),
(67,  23,  28900.00, 'Pending',   NULL,          'Not Applicable'),
(11,  145, 39500.25, 'Approved',  '2025-05-01', 'Not Applicable'),
(99,  56,  7100.00,  'Rejected',  '2025-03-22', 'Incomplete Documents'),
(38,  178, 22400.50, 'Approved',  '2025-01-09', 'Not Applicable'),
(72,  89,  14700.75, 'Pending',   NULL,          'Not Applicable'),
(54,  134, 49800.00, 'Rejected',  '2025-04-17', 'Policy Expired'),
(16,  61,  3200.25,  'Approved',  '2025-02-28', 'Not Applicable'),
(83,  197, 36100.50, 'Pending',   NULL,          'Not Applicable'),
(29,  42,  18500.00, 'Rejected',  '2025-05-10', 'Incomplete Documents'),
(61,  115, 27300.75, 'Approved',  '2025-01-20', 'Not Applicable'),
(47,  73,  43600.00, 'Pending',   NULL,          'Not Applicable'),
(95,  158, 9800.25,  'Rejected',  '2025-03-08', 'Policy Expired'),
(18,  29,  33200.50, 'Approved',  '2025-04-25', 'Not Applicable'),
(74,  142, 16400.75, 'Pending',   NULL,          'Not Applicable'),
(32,  85,  48100.00, 'Rejected',  '2025-02-14', 'Incomplete Documents'),
(58,  169, 6700.25,  'Approved',  '2025-05-18', 'Not Applicable'),
(86,  51,  24900.50, 'Pending',   NULL,          'Not Applicable'),
(13,  124, 41300.75, 'Rejected',  '2025-01-31', 'Policy Expired'),
(69,  37,  11200.00, 'Approved',  '2025-03-15', 'Not Applicable'),
(41,  163, 37600.25, 'Pending',   NULL,          'Not Applicable'),
(97,  92,  20100.50, 'Rejected',  '2025-04-09', 'Incomplete Documents'),
(25,  147, 45800.75, 'Approved',  '2025-02-06', 'Not Applicable'),
(63,  68,  8300.00,  'Pending',   NULL,          'Not Applicable'),
(49,  131, 29700.25, 'Rejected',  '2025-05-22', 'Policy Expired'),
(81,  14,  17100.50, 'Approved',  '2025-01-17', 'Not Applicable'),
(36,  187, 44500.75, 'Pending',   NULL,          'Not Applicable'),
(74,  53,  13600.00, 'Rejected',  '2025-03-29', 'Incomplete Documents'),
(52,  116, 32800.25, 'Approved',  '2025-04-13', 'Not Applicable'),
(88,  79,  4500.50,  'Pending',   NULL,          'Not Applicable'),
(21,  152, 40200.75, 'Rejected',  '2025-02-21', 'Policy Expired'),
(65,  38,  23100.00, 'Approved',  '2025-05-07', 'Not Applicable'),
(43,  171, 46700.25, 'Pending',   NULL,          'Not Applicable'),
(77,  95,  10400.50, 'Rejected',  '2025-01-24', 'Incomplete Documents'),
(19,  138, 35300.75, 'Approved',  '2025-03-18', 'Not Applicable'),
(55,  62,  21800.00, 'Pending',   NULL,          'Not Applicable'),
(93,  175, 48900.25, 'Rejected',  '2025-04-30', 'Policy Expired'),
(27,  47,  7600.50,  'Approved',  '2025-02-11', 'Not Applicable'),
(71,  120, 26400.75, 'Pending',   NULL,          'Not Applicable'),
(39,  83,  42700.00, 'Rejected',  '2025-05-25', 'Incomplete Documents'),
(85,  166, 15900.25, 'Approved',  '2025-01-06', 'Not Applicable'),
(57,  29,  34100.50, 'Pending',   NULL,          'Not Applicable'),
(14,  143, 19300.75, 'Rejected',  '2025-03-04', 'Policy Expired');

SET FOREIGN_KEY_CHECKS = 1;

select * from Insurance_Claims;

SET FOREIGN_KEY_CHECKS = 0;

INSERT INTO Department_Doctors (doctor_id, department_id) VALUES
(3,  7),
(17, 2),
(8,  5),
(25, 9),
(12, 1),
(29, 6),
(5,  3),
(21, 8),
(14, 4),
(7,  10),
(27, 2),
(1,  6),
(19, 9),
(11, 3),
(24, 7),
(6,  1),
(30, 5),
(16, 8),
(9,  4),
(22, 10),
(4,  2),
(18, 6),
(13, 9),
(26, 3),
(2,  7),
(20, 1),
(28, 5),
(15, 8),
(10, 4),
(23, 10),
(7,  6),
(17, 3),
(5,  9),
(29, 2),
(11, 7),
(3,  5),
(22, 1),
(8,  8),
(16, 4),
(25, 10);

SET FOREIGN_KEY_CHECKS = 1;

select * from Department_Doctors;

SET FOREIGN_KEY_CHECKS = 0;

INSERT INTO Prescription_Items (prescription_id, medicine_id, dosage, duration) VALUES
(45,  12, '1 Tablet',  '5 Days'),
(132, 38, '2 Tablets', '1 Week'),
(78,  7,  '5 ml',      '3 Days'),
(189, 24, '10 ml',     '2 Weeks'),
(23,  41, '1 Capsule', '10 Days'),
(156, 15, '1 Tablet',  '1 Week'),
(67,  33, '2 Tablets', '5 Days'),
(198, 9,  '5 ml',      '3 Days'),
(34,  47, '10 ml',     '10 Days'),
(121, 22, '1 Capsule', '2 Weeks'),
(89,  5,  '1 Tablet',  '5 Days'),
(167, 39, '2 Tablets', '1 Week'),
(12,  18, '5 ml',      '3 Days'),
(143, 31, '10 ml',     '2 Weeks'),
(56,  44, '1 Capsule', '10 Days'),
(178, 11, '1 Tablet',  '1 Week'),
(29,  27, '2 Tablets', '5 Days'),
(112, 3,  '5 ml',      '3 Days'),
(87,  49, '10 ml',     '10 Days'),
(163, 16, '1 Capsule', '2 Weeks'),
(41,  8,  '1 Tablet',  '5 Days'),
(195, 35, '2 Tablets', '1 Week'),
(74,  21, '5 ml',      '3 Days'),
(138, 43, '10 ml',     '2 Weeks'),
(19,  6,  '1 Capsule', '10 Days'),
(152, 28, '1 Tablet',  '1 Week'),
(63,  14, '2 Tablets', '5 Days'),
(187, 46, '5 ml',      '3 Days'),
(36,  2,  '10 ml',     '10 Days'),
(119, 37, '1 Capsule', '2 Weeks'),
(82,  19, '1 Tablet',  '5 Days'),
(171, 10, '2 Tablets', '1 Week'),
(47,  42, '5 ml',      '3 Days'),
(134, 25, '10 ml',     '2 Weeks'),
(9,   48, '1 Capsule', '10 Days'),
(161, 13, '1 Tablet',  '1 Week'),
(53,  30, '2 Tablets', '5 Days'),
(196, 4,  '5 ml',      '3 Days'),
(71,  45, '10 ml',     '10 Days'),
(128, 20, '1 Capsule', '2 Weeks'),
(38,  32, '1 Tablet',  '5 Days'),
(183, 7,  '2 Tablets', '1 Week'),
(65,  17, '5 ml',      '3 Days'),
(147, 40, '10 ml',     '2 Weeks'),
(22,  23, '1 Capsule', '10 Days'),
(159, 50, '1 Tablet',  '1 Week'),
(94,  1,  '2 Tablets', '5 Days'),
(174, 36, '5 ml',      '3 Days'),
(31,  29, '10 ml',     '10 Days'),
(116, 8,  '1 Capsule', '2 Weeks'),
(57,  44, '1 Tablet',  '5 Days'),
(191, 15, '2 Tablets', '1 Week'),
(76,  26, '5 ml',      '3 Days'),
(142, 38, '10 ml',     '2 Weeks'),
(17,  11, '1 Capsule', '10 Days'),
(165, 47, '1 Tablet',  '1 Week'),
(48,  3,  '2 Tablets', '5 Days'),
(199, 22, '5 ml',      '3 Days'),
(83,  34, '10 ml',     '10 Days'),
(126, 9,  '1 Capsule', '2 Weeks'),
(39,  41, '1 Tablet',  '5 Days'),
(177, 18, '2 Tablets', '1 Week'),
(61,  6,  '5 ml',      '3 Days'),
(148, 33, '10 ml',     '2 Weeks'),
(24,  49, '1 Capsule', '10 Days'),
(155, 14, '1 Tablet',  '1 Week'),
(92,  27, '2 Tablets', '5 Days'),
(169, 5,  '5 ml',      '3 Days'),
(44,  42, '10 ml',     '10 Days'),
(123, 20, '1 Capsule', '2 Weeks'),
(58,  37, '1 Tablet',  '5 Days'),
(185, 10, '2 Tablets', '1 Week'),
(27,  46, '5 ml',      '3 Days'),
(136, 2,  '10 ml',     '2 Weeks'),
(13,  31, '1 Capsule', '10 Days'),
(162, 43, '1 Tablet',  '1 Week'),
(50,  16, '2 Tablets', '5 Days'),
(193, 28, '5 ml',      '3 Days'),
(79,  7,  '10 ml',     '10 Days'),
(130, 39, '1 Capsule', '2 Weeks'),
(42,  24, '1 Tablet',  '5 Days'),
(179, 12, '2 Tablets', '1 Week'),
(66,  48, '5 ml',      '3 Days'),
(144, 21, '10 ml',     '2 Weeks'),
(21,  35, '1 Capsule', '10 Days'),
(157, 4,  '1 Tablet',  '1 Week'),
(96,  17, '2 Tablets', '5 Days'),
(172, 45, '5 ml',      '3 Days'),
(33,  30, '10 ml',     '10 Days'),
(118, 13, '1 Capsule', '2 Weeks'),
(55,  50, '1 Tablet',  '5 Days'),
(188, 23, '2 Tablets', '1 Week'),
(73,  8,  '5 ml',      '3 Days'),
(140, 36, '10 ml',     '2 Weeks'),
(18,  19, '1 Capsule', '10 Days'),
(153, 40, '1 Tablet',  '1 Week'),
(86,  1,  '2 Tablets', '5 Days'),
(168, 29, '5 ml',      '3 Days'),
(43,  44, '10 ml',     '10 Days'),
(125, 11, '1 Capsule', '2 Weeks'),
(60,  26, '1 Tablet',  '5 Days'),
(190, 33, '2 Tablets', '1 Week'),
(77,  15, '5 ml',      '3 Days'),
(146, 47, '10 ml',     '2 Weeks'),
(25,  6,  '1 Capsule', '10 Days'),
(158, 38, '1 Tablet',  '1 Week'),
(91,  22, '2 Tablets', '5 Days'),
(173, 9,  '5 ml',      '3 Days'),
(40,  43, '10 ml',     '10 Days'),
(120, 25, '1 Capsule', '2 Weeks'),
(54,  14, '1 Tablet',  '5 Days'),
(186, 32, '2 Tablets', '1 Week'),
(69,  3,  '5 ml',      '3 Days'),
(145, 48, '10 ml',     '2 Weeks'),
(20,  17, '1 Capsule', '10 Days'),
(160, 5,  '1 Tablet',  '1 Week'),
(97,  41, '2 Tablets', '5 Days'),
(175, 20, '5 ml',      '3 Days'),
(35,  34, '10 ml',     '10 Days'),
(115, 7,  '1 Capsule', '2 Weeks'),
(52,  46, '1 Tablet',  '5 Days'),
(192, 13, '2 Tablets', '1 Week'),
(80,  28, '5 ml',      '3 Days'),
(137, 37, '10 ml',     '2 Weeks'),
(15,  2,  '1 Capsule', '10 Days'),
(154, 42, '1 Tablet',  '1 Week'),
(88,  19, '2 Tablets', '5 Days'),
(170, 10, '5 ml',      '3 Days'),
(46,  45, '10 ml',     '10 Days'),
(122, 23, '1 Capsule', '2 Weeks'),
(59,  31, '1 Tablet',  '5 Days'),
(184, 16, '2 Tablets', '1 Week'),
(28,  49, '5 ml',      '3 Days'),
(135, 4,  '10 ml',     '2 Weeks'),
(11,  27, '1 Capsule', '10 Days'),
(164, 39, '1 Tablet',  '1 Week'),
(51,  8,  '2 Tablets', '5 Days'),
(197, 21, '5 ml',      '3 Days'),
(75,  35, '10 ml',     '10 Days'),
(129, 12, '1 Capsule', '2 Weeks'),
(37,  50, '1 Tablet',  '5 Days'),
(176, 24, '2 Tablets', '1 Week'),
(64,  6,  '5 ml',      '3 Days'),
(141, 43, '10 ml',     '2 Weeks'),
(16,  18, '1 Capsule', '10 Days');

SET FOREIGN_KEY_CHECKS = 1;

select * from Prescription_Items;


SELECT COUNT(*) AS tables_with_data
FROM information_schema.tables
WHERE table_schema = 'hms'
AND table_rows > 0;

 
SELECT table_name, table_rows
FROM information_schema.tables
WHERE table_schema = 'hms'
AND table_rows > 0;



select *
from Departments;   
   
use hms;

-- Scenario questions
-- 1. List all male patients along with their email and phone number.
select email,phone_number
from Patients
where gender="Male";

-- 2. Find patients who are married AND have nationality as Indian OR Tamil.
select *
from Patients
where marital_status="Married"
      and (nationality="Indian"
      or preferred_language="Tamil");
      
-- 3. Show all rooms where the charge per day is greater than 4000. 
select *
from Rooms
where charge_per_day > 4000;

-- 4. Find all patients whose date of birth is between 1990-01-01 and 2000-12-31. 
select *
from Patients
where date_of_birth between "1990-01-01" and "2000-12-31";

-- 5. List all doctors whose specialization is one of: Cardiologist, Neurologist, or Dermatologist. 
select *
from Doctors
where specialization in ("Cardiologist","Neurologist","Dermatologist");

-- 6. Find all patients whose name starts with the letter "A". 
select *
from Patients
where name like "A%";

-- 7. List all patients whose blood group has not been recorded yet.
select *
from Patients
where blood_group is not null;

-- Null value only
select *
from Patients
where blood_group is null;

-- 8. List the top 5 most expensive rooms ordered by charge per day descending. 
select *
from Rooms
order by charge_per_day desc
limit 5;

-- 9. Find all distinct blood groups present among patients. 
select distinct blood_group
from Patients
where blood_group is not null;


-- 10. Display each doctor's name and consultation fee with column aliases "Doctor Name" and "Fee". Basic Aliases (AS)
select name as Doctor_Name,consultation_fee as Fee
from Doctors;

--  11. Show patient name and their insurance provider name for all insured patients. 
select 
    a.name,
    b.provider_name,
    b.insurance_type,
    b.issue_date,
    b.claim_limit
from Patients as a
inner join Patient_insurance as b
on a.patient_id=b.patient_id;

-- 12 . Find the total number of appointments, and the average, max, and min token numbers. 
select count(appointment_id) as Total_Number_of_appointments,
	   avg(token_number) as Average_Token_numbers,
       min(token_number) as Minimum_Token_numbers
from Appointments;   

-- 13. Count the number of patients grouped by their marital status.    
select marital_status,count(patient_id) as Number_of_patients
from Patients
where marital_status is not null
group by marital_status;

-- 14. Retrieve all medicines that expire before 2026-06-01. 
select *
from Medicines
where expiry_date < "2026-06-01";   

-- 15. Show all billing records where the final amount is between 1000 and 3000. 
select *
from billing
where final_amount between 1000 and 3000;

-- 16.List staff whose role is either "Nurse" or "Technician" using "in" operator.
select *
from staff
where role in ("Nurse","Technician");

-- 17.Show the 3 most recently added patient admission records. 
select *
from patient_admissions
order by admit_date desc
limit 3;

-- 18. Find all medicines whose name contains the word "cin" anywhere.
select *
from medicines
where name like "%cin%";

-- 19. Find all patients whose name starts with a vowel.
select *
from Patients
where (name like "A%"
      or name like "E%"
      or name like "I%"
      or name like "O%"
      or name like "U%")
      and
      (name like "%a"
      or name like "%e"
      or name like "%i"
      or name like "%o"
      or name like "%u");
      
-- 20. Count how many staff members work in each department. 
select department_id,count(staff_id) as Total_staff_members
from staff
group by department_id;

-- 21 Find departments that have more than 2 doctors assigned to them. 
select department_id,count(doctor_id) as Total_doctors
from doctors
group by department_id
having count(doctor_id) > 2;

-- 22. List all patients along with their emergency contact name (show NULL if no contact exists). 
-- desc Patients; -- patient_id is PK
-- desc emergency_contacts; -- patient_id is foreign key

select 
   a.name,
   a.gender,
   a.phone_number,
   a.address,
   a.blood_group,
   a.date_of_birth,
   a.marital_status,
   a.is_critical_condition,
   b.name as Contact_name,
   b.relation
from Patients as a  
left join emergency_contacts as b
on a.patient_id=b.patient_id; 

-- 23. Show patient name, doctor name, and appointment date for all completed appointments.
-- desc Patients -- patient_id is PK
-- desc doctors; -- doctor_id is PK
-- desc appointments; -- appintment_id is PK and patient_id,doctor_id are FK
select 
       a.name as Patient_name,
       b.name as Doctor_name,
       c.date as Appointment_date
from Patients as a   
inner join appointments as c  
on a.patient_id=c.patient_id
inner join doctors as b
on b.doctor_id=c.doctor_id
where c.status="Completed";
	
-- 24. Find doctors whose average patient rating is above 3.5. 

select doctor_id,avg(rating) as Average_rating
from doctor_reviews
group by doctor_id
having avg(rating) > 3.5;

-- 25. List all rooms and their current admission record, including rooms with no active admission. 
desc rooms; -- room_id is PK
desc patient_admissions; -- admission_id is pk and patient_id,room_id are fk
select
   a.room_id,
   a.room_type,
   a.charge_per_day,
   a.status,
   a.floor_number,
   a.capacity,
   
   b.patient_id,
   b.admit_date,
   b.discharge_date,
   b.reason
from rooms as a   
left join patient_admissions as b
on a.room_id=b.room_id;

-- 26. Find all doctors who have attended more than 5 patients, along with their specialization and total patient count.
desc doctors; -- doctor_id is primary key,department_id is foreign key
desc appointments;  -- doctor_id,patient_id are fk and appointment_id is pk

select 
   a.name,
   a.specialization,
   count(b.patient_id) as Total_Patients
from doctors as a   
inner join appointments as b 
on a.doctor_id=b.doctor_id
group by a.name,a.specialization
having count(b.patient_id)>5;
  
-- 27) List departments where the average consultation fee of their doctors is greater than 800, along with the department name and average fee.
desc departments; -- department_id is pk and hod is fk
desc doctors; -- doctor_id is pk and dept_id is fk

select
   a.department_name,
   avg(b.consultation_fee) as Average_Consultation_fees
from departments as a
inner join doctors as b   
on a.department_id=b.department_id
group by a.department_name
having avg(consultation_fee)>800;

-- 28. Find all patients who have been admitted at least once (using a subquery).
select name
from Patients
where patient_id in (
	select patient_id
    from patient_admissions
);  

-- 29. Find all patients whose billing final amount is above the overall average billing amount.

select name
from patients
where patient_id in (
   select patient_id
   from billing
   where total_amount>(
      select avg(total_amount)
      from billing
    )
);    

-- 30. List doctors who have never been assigned any appointment.Subquery
SELECT name
FROM doctors
WHERE doctor_id NOT IN (
    SELECT doctor_id
    FROM appointments
);   

-- 31. Label each appointment as "Morning", "Afternoon", or "Evening" based on its time
select 
    appointment_id,
    patient_id,
    time,
    
    case
        when hour(time) < 12 then 'Morning'
        when hour(time) >= 12 
             and hour(time) < 17 then 'Afternoon'
        else 'Evening'
    end as session_time
from Appointments;

-- 32. Classify each medicine's stock as "Low" (<80), "Medium" (80–150), or "High" (>150) based on quantity.

select medicine_id,name,quantity,
case
   when quantity<80 then "Low"
   when quantity>=80 and quantity<=150 then "Medium"
   else "High"
end as stock_status
from medicines;

-- 33. Retrieve billing records where the Final_Amount is greater than the average Final_Amount of all bills.
-- select avg(final_amount) as Average_final_amount
-- from billing;

select bill_id,patient_id,final_amount
from Billing
where final_amount >
(
    select avg(final_amount) 
    from billing
);

-- 34. Display pharmacy sales where Quantity is greater than the average quantity sold per medicine.
select *
from Pharmacy_sales as a
where quantity>
(
   select avg(quantity)
   from Pharmacy_sales
   where medicine_id=a.medicine_id
);

-- 35. Calculate the cumulative final amount for each bill based on bill date.
select
   bill_id,
   patient_id,
   bill_date,
   final_amount,
   sum(final_amount)
   over(order by bill_date) as Cumulative_total
from Billing;   

-- 35. Retrieve bills where Final_Amount is within 10% of the highest bill amount
select *
from Billing 
where final_amount >=
(
   select max(final_amount)*0.9
   from Billing
);

-- 36. List all doctors who have at least one pending lab test ordered under their name. 
select doctor_id,name
from doctors as d
where exists
(
   select 1
   from Lab_tests as l
   where l.doctor_id=d.doctor_id
   and l.test_status="Pending"
);

-- 37. Display each patient's full name in uppercase along with their email in lowercase.”
select 
   upper(name) as Patient_name,
   lower(email) as Email
from Patients;

-- 38. . Calculate the age of each patient.
select patient_id,name,
timestampdiff(year,date_of_birth,curdate()) as Age
from Patients;


-- 39. Calculate how many days each patient's insurance policy has been active since its issue date.
select
   patient_id,
   provider_name,
   issue_date,
   datediff(curdate(),issue_date) as Active_days
from Patient_insurance;   
   
-- 40. Rank all doctors based on their consultation fee within each department, with the highest consultation fee getting Rank 1.
select 
   name,
   department_id,
   consultation_fee,
   rank() over (partition by department_id order by consultation_fee desc) as fee_rank
from doctors;

-- 41 .For each patient, display the previous bill amount along with the current bill amount from the Billing table.
SELECT patient_id,
       bill_date,
       final_amount,
       LAG(final_amount)
       OVER(
           PARTITION BY patient_id
           ORDER BY bill_date
       ) AS previous_bill
FROM Billing;

-- 42. Show each appointment date and the next appointment date for same patient
SELECT patient_id, date AS current_appointment,
       LEAD(date) OVER (PARTITION BY patient_id ORDER BY date) AS next_appointment
FROM Appointments;

-- SET OPERATIONS
-- UNION
-- 43. Display a combined list of all patients and staff members along with their phone numbers.
select
   name,
   phone_number as Phone
from Patients
Union
select 
   name,
   phone
   -- "staff" as type
from Staff;  

-- INTERSECT 
-- 44. Patients who have both an appointment AND an admission
SELECT patient_id 
FROM Appointments
WHERE patient_id IN 
(
   SELECT patient_id 
   FROM Patient_Admissions
);

-- EXCEPT
-- 45. Patients who have appointments but NO billing record
SELECT DISTINCT patient_id 
FROM Appointments
WHERE patient_id NOT IN 
(
   SELECT patient_id
   FROM Billing
);

-- TRANSACTIONS
-- BEGIN / COMMIT

-- 46. Write an SQL transaction to:
--     insert a new record into Patient_Admissions
--     create a corresponding billing record in Billing
-- 	save both operations permanently only if all queries execute successfully.
start transaction;

Insert into Patient_Admissions(patient_id,room_id,admit_date,reason)
values(10,3,curdate(),"Fever");

INSERT INTO Billing (patient_id, total_amount, bill_date, tax_amount, discount, final_amount, payment_status)
VALUES (10, 2000, CURDATE(), 200, 0, 2200, 'Pending');

COMMIT;

-- Rollback

-- 47. Write an SQL transaction to:
start transaction;

-- update the status of a room as Occupied
UPDATE Rooms 
SET status = 'Occupied'
WHERE room_id = 5;
 
 select * from rooms;
 
-- update the corresponding bed status as Occupied
UPDATE Beds 
SET status = 'Occupied'
WHERE room_id = 5;
 
 select * from beds; 
 
-- rollback all changes if any error occurs
ROLLBACK;

-- otherwise permanently save the changes using COMMIT.
COMMIT;

-- savepoint
-- 48. Write an SQL transaction to:
START TRANSACTION;

-- insert a payment record into the Payments table
INSERT INTO Payments (bill_id, amount_paid, payment_mode, payment_date)
VALUES (10, 5000, 'Cash', CURDATE());
    
-- create a SAVEPOINT after the insertion
SAVEPOINT payment_done;

-- update the billing status as Paid
UPDATE Billing 
SET payment_status = 'Paid' 
WHERE bill_id = 10;

-- rollback only the update operation if an error occurs after the savepoint
ROLLBACK TO payment_done;

-- finally commit the successful changes.
COMMIT;

USE hms;

-- VIEWS
-- 49. Create a view named Patient_Summary to display patient details, insurance details, and emergency contact information using LEFT JOIN.
-- Patient full summary view
CREATE VIEW Patient_Summary AS
SELECT p.patient_id,
       p.name,
       p.gender,
       p.blood_group,
       pi.provider_name,
       pi.insurance_type,
       ec.name AS emergency_contact,
       ec.relation
FROM Patients p
LEFT JOIN Patient_Insurance pi 
ON p.patient_id = pi.patient_id
LEFT JOIN Emergency_Contacts ec
ON p.patient_id = ec.patient_id;
 
 DROP VIEW Patient_Summary;
 
 -- 50 . Retrieve all male patients from the Patient_Summary view.
 SELECT * 
 FROM Patient_Summary
 WHERE gender = 'Male';

-- 51. Create a view named Active_Doctors to display active doctors and update the consultation fee of a specific doctor through the view.
CREATE VIEW Active_Doctors AS
SELECT doctor_id, name, specialization, consultation_fee
FROM Doctors
WHERE status = 'Active';

UPDATE Active_Doctors
 SET consultation_fee = 900
 WHERE doctor_id = 3;
 
-- stored procedures
-- 52. Create a stored procedure named GetPatientAppointments to retrieve all appointment records for a given patient 
-- using an IN parameter. Then execute the procedure for patient ID 5.

use hms;

DELIMITER $$
CREATE PROCEDURE GetPatientAppointments(IN p_id INT)
BEGIN
    SELECT * FROM Appointments WHERE patient_id = p_id;
END$$
DELIMITER ;

CALL GetPatientAppointments(5);

-- 53. Create an AFTER INSERT trigger named after_admission_insert to automatically update the room status as Occupied whenever a new patient 
-- admission record is inserted into the Patient_Admissions table.
-- Auto-update room status to Occupied when a patient is admitted
DELIMITER $$
CREATE TRIGGER after_admission_insert
AFTER INSERT ON Patient_Admissions
FOR EACH ROW
BEGIN
    UPDATE Rooms SET status = 'Occupied' WHERE room_id = NEW.room_id;
END$$
DELIMITER ;

INSERT INTO Patient_Admissions(
    patient_id,
    room_id,
    admit_date
)
VALUES(
    10,
    6,
    CURDATE()
);


-- UPDATE Rooms
-- SET status='Occupied'
-- WHERE room_id=3;
-- intha query thevai illa automatica update aagum yen na triger code la implement panniruku

SELECT *
FROM Rooms
WHERE room_id = 6;


select * from rooms;

-- Index
-- 54. Create an index named idx_patient_name on the name column of the Patients table to improve search performance.
CREATE INDEX idx_patient_name 
ON Patients(name);

SELECT *
FROM Patients
WHERE name = 'Arun Kumar';

-- 55. Create a composite index named idx_appt_doctor_date on the doctor_id and date columns of the Appointments table to optimize queries filtered by both doctor and appointment date.
CREATE INDEX idx_appt_doctor_date
ON Appointments(doctor_id, date);

SELECT *
FROM Appointments
WHERE doctor_id = 3
AND date = '2025-05-01';

-- 56. Create a unique index named idx_unique_phone on the phone_number column of the Patients table to prevent duplicate phone numbers.
CREATE UNIQUE INDEX idx_unique_phone
ON Patients(phone_number);


SHOW INDEX
FROM Patients;

-- Drop index
DROP INDEX idx_patient_name ON Patients;
    

    
    















