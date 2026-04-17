create database sundasfoundation;
use sundasfoundation;
CREATE TABLE Donor (
    Donor_id INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    Donor_name VARCHAR(100) NOT NULL,
    Donor_bloodtype VARCHAR(10) NOT NULL,
    Donor_CNIC VARCHAR(20) UNIQUE NOT NULL,
    Donor_age INT NOT NULL,
    Donor_gender VARCHAR(10) NOT NULL,
    Donor_PhoneNo VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE Volunteer (
    Volunteer_id INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    Volunteer_name VARCHAR(100) NOT NULL,
    Supervisor_id INT,
	Volunteer_bloodtype VARCHAR(10) NOT NULL,
    FOREIGN KEY (Supervisor_id) REFERENCES Volunteer(Volunteer_id)
);

CREATE TABLE Blood_Camp (
    Camp_id INT AUTO_INCREMENT PRIMARY KEY,
    Address VARCHAR(255) NOT NULL,
    Number_of_donors INT 
);

CREATE TABLE Donation_History (
    Donor_id INT PRIMARY KEY,
    Last_donation DATE,
    Reactions TEXT,
    Number_of_donations INT ,
    FOREIGN KEY (Donor_id) REFERENCES Donor(Donor_id)
);

CREATE TABLE Patient (
    Patient_id INT AUTO_INCREMENT PRIMARY KEY,
    Patient_name VARCHAR(100) NOT NULL,
    Patient_bloodtype VARCHAR(10) NOT NULL,
    Patient_CNIC VARCHAR(20) UNIQUE NOT NULL,
    Patient_age INT NOT NULL,
    Patient_gender VARCHAR(10) NOT NULL,
    Patient_PhoneNo VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE Sponsor (
    Sponsor_id INT AUTO_INCREMENT PRIMARY KEY,
    Amount DECIMAL(10,2) NOT NULL,
    Association VARCHAR(100) NOT NULL,
    Patient_id INT,
    FOREIGN KEY (Patient_id) REFERENCES Patient(Patient_id)
    
);

CREATE TABLE Blood_Request (
    Request_ID INT AUTO_INCREMENT PRIMARY KEY,
    Requested_bloodtype VARCHAR(10) NOT NULL,
    Donor_id INT NOT NULL,
    FOREIGN KEY (Donor_id) REFERENCES Donor(Donor_id)
);

CREATE TABLE Doctor (
    Doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    Doctor_name VARCHAR(100) NOT NULL,
    Doctor_CNIC VARCHAR(20) UNIQUE NOT NULL,
    Doctor_PhoneNo VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE Treatment (
    Treatment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Duration VARCHAR(50) NOT NULL,
    Medicine TEXT NOT NULL
);

CREATE TABLE Medical_History (
    Patient_id INT PRIMARY KEY,
    Medications TEXT,
    Surgeries TEXT,
    Past_illness TEXT,
    FOREIGN KEY (Patient_id) REFERENCES Patient(Patient_id)
);

CREATE TABLE Worker (
    Worker_id INT AUTO_INCREMENT PRIMARY KEY,
    Worker_name VARCHAR(100) NOT NULL,
    Worker_CNIC VARCHAR(20) UNIQUE NOT NULL,
    Worker_age INT NOT NULL,
    Worker_gender VARCHAR(10) NOT NULL,
    Worker_PhoneNo VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE Ward (
    Ward_ID INT AUTO_INCREMENT PRIMARY KEY,
    Ward_name VARCHAR(100) NOT NULL,
    Location VARCHAR(100) NOT NULL,
    Doctor_id int,
    manager_id int not null,
    FOREIGN KEY (Doctor_id) REFERENCES Doctor(Doctor_id),
    FOREIGN KEY (manager_id) REFERENCES worker(worker_id)
);
CREATE TABLE Participation (
    Volunteer_id INT NOT NULL,
    Camp_id INT NOT NULL,
    Date DATE NOT NULL,
    PRIMARY KEY (Volunteer_id, Camp_id, Date),
    FOREIGN KEY (Volunteer_id) REFERENCES Volunteer(Volunteer_id),
    FOREIGN KEY (Camp_id) REFERENCES Blood_Camp(Camp_id)
);

CREATE TABLE Donor_BloodCamp (
    Donor_id INT NOT NULL,
    Camp_id INT NOT NULL,
    Date DATE NOT NULL,
    PRIMARY KEY (Donor_id, Camp_id, Date),
    FOREIGN KEY (Donor_id) REFERENCES Donor(Donor_id),
    FOREIGN KEY (Camp_id) REFERENCES Blood_Camp(Camp_id)
);

CREATE TABLE Donor_Patient (
    Donor_id INT NOT NULL,
    Patient_id INT NOT NULL,
    Date DATE NOT NULL,
    PRIMARY KEY (Donor_id, Patient_id, Date),
    FOREIGN KEY (Donor_id) REFERENCES Donor(Donor_id),
    FOREIGN KEY (Patient_id) REFERENCES Patient(Patient_id)
);

CREATE TABLE Patient_Treatment (
    Patient_id INT NOT NULL,
    Doctor_id INT NOT NULL,
    Treatment_id INT NOT NULL,
    Date DATE NOT NULL,
    PRIMARY KEY (Patient_id, Doctor_id, Treatment_id, Date),
    FOREIGN KEY (Patient_id) REFERENCES Patient(Patient_id),
	FOREIGN KEY (Doctor_id) REFERENCES Doctor(Doctor_id),
    FOREIGN KEY (Treatment_id) REFERENCES Treatment(Treatment_ID)
);

CREATE TABLE Worker_Ward (
    Worker_id INT NOT NULL,
    Ward_id INT NOT NULL,
    PRIMARY KEY (Worker_id, Ward_id),
    FOREIGN KEY (Worker_id) REFERENCES Worker(Worker_id),
    FOREIGN KEY (Ward_id) REFERENCES Ward(Ward_ID)
);

CREATE TABLE Qualification (
    Qualification_id INT AUTO_INCREMENT,
    Doctor_id INT NOT NULL,
    Experience INT NOT NULL,
    Education VARCHAR(100) NOT NULL,
    PRIMARY KEY (Qualification_id, Doctor_id),
    FOREIGN KEY (Doctor_id) REFERENCES Doctor(Doctor_id)
);

CREATE TABLE Referral (
    Referrer_id INT NOT NULL,
    Referee_id INT NOT NULL,
    PRIMARY KEY (Referrer_id, Referee_id),
    FOREIGN KEY (Referrer_id) REFERENCES Donor(Donor_id),
    FOREIGN KEY (Referee_id) REFERENCES Donor(Donor_id)
);
INSERT INTO Donor (Donor_name, Donor_bloodtype, Donor_CNIC, Donor_age, Donor_gender, Donor_PhoneNo) VALUES
('John Cooper', 'A+', '35202-1424451-1', 21, 'male', '0320-3242451'),
('Emily Smith', 'B+', '35201-5544123-2', 25, 'female', '0311-8745123'),
('David Lee', 'O+', '35203-7812345-3', 30, 'male', '0333-7654321'),
('Sophia Khan', 'AB+', '35204-2345678-4', 22, 'female', '0300-1234567'),
('Liam Ali', 'A-', '35205-9988776-5', 28, 'male', '0301-9988776'),
('Ava Rehman', 'B-', '35206-1112233-6', 19, 'female', '0312-1122334'),
('Noah Ahmed', 'O-', '35207-4455667-7', 35, 'male', '0321-2233445'),
('Mia Tariq', 'AB-', '35208-5566778-8', 26, 'female', '0331-3344556'),
('Ethan Javed', 'A+', '35209-6677889-9', 24, 'male', '0340-4455667'),
('Isabella Malik', 'B+', '35210-7788990-0', 20, 'female', '0302-5566778'),
('Lucas Sheikh', 'O+', '35211-8899001-1', 29, 'male', '0341-6677889'),
('Charlotte Zaman', 'AB+', '35212-9900112-2', 27, 'female', '0322-7788990'),
('Mason Nawaz', 'A-', '35213-1111223-3', 31, 'male', '0332-8899001'),
('Amelia Saeed', 'B-', '35214-2222334-4', 23, 'female', '0303-9900112'),
('Logan Qureshi', 'O-', '35215-3333445-5', 34, 'male', '0313-1111223'),
('Harper Farooq', 'AB-', '35216-4444556-6', 21, 'female', '0342-2222334'),
('James Raza', 'A+', '35217-5555667-7', 22, 'male', '0323-3333445'),
('Evelyn Mirza', 'B+', '35218-6666778-8', 26, 'female', '0333-4444556'),
('Benjamin Yousaf', 'O+', '35219-7777889-9', 28, 'male', '0343-5555667'),
('Abigail Hanif', 'AB+', '35220-8888990-0', 24, 'female', '0304-6666778');
INSERT INTO Blood_Camp (Address, Number_of_donors) VALUES
('Allama Iqbal Town, Lahore', 45),
('Gulshan-e-Iqbal, Karachi', 52),
('F-10 Markaz, Islamabad', 38),
('Model Town, Lahore', 60),
('Satellite Town, Rawalpindi', 49),
('North Nazimabad, Karachi', 55),
('Johar Town, Lahore', 42),
('G-9, Islamabad', 37),
('DHA Phase 6, Karachi', 50),
('Bahria Town, Rawalpindi', 33),
('Clifton Block 5, Karachi', 47),
('Gulberg III, Lahore', 58),
('Blue Area, Islamabad', 41),
('Korangi Industrial Area, Karachi', 29),
('Askari 10, Lahore', 36);
INSERT INTO Donation_History (Donor_id, Last_donation, Reactions, Number_of_donations) VALUES
(1, '2025-03-10', 'None', 5),
(2, '2025-01-22', 'Mild dizziness', 3),
(3, '2024-12-15', 'None', 4),
(4, '2025-04-05', 'Nausea', 6),
(5, '2024-11-30', 'None', 2),
(6, '2025-02-18', 'Fatigue', 3),
(7, '2025-03-25', 'None', 5),
(8, '2025-01-10', 'Lightheadedness', 4),
(9, '2025-04-01', 'None', 6),
(10, '2024-10-20', 'Mild headache', 2),
(11, '2025-03-15', 'None', 5),
(12, '2025-02-05', 'None', 3),
(13, '2024-12-01', 'Sweating', 4),
(14, '2025-04-12', 'None', 5),
(15, '2025-01-28', 'Dizziness and fatigue', 3);
INSERT INTO Volunteer (Volunteer_name, Supervisor_id, Volunteer_bloodtype) VALUES
('Ali Raza', NULL, 'A+'),
('Fatima Khan', NULL, 'B+'),
('Usman Tariq', NULL, 'O+'),
('Sara Ahmed', 1, 'AB+'),
('Bilal Sheikh', 1, 'A-'),
('Hina Qureshi', 2, 'B-'),
('Zain Malik', 2, 'O-'),
('Ayesha Rehman', 3, 'AB-'),
('Hamza Ali', 1, 'A+'),
('Nida Hassan', 3, 'B+'),
('Omar Javed', 4, 'O+'),
('Kiran Yousaf', 5, 'AB+'),
('Rehan Mirza', 6, 'A-'),
('Mahnoor Zafar', 7, 'B-'),
('Taha Nawaz', 8, 'O+');
INSERT INTO Patient (Patient_name, Patient_bloodtype, Patient_CNIC, Patient_age, Patient_gender, Patient_PhoneNo) VALUES
('Ahmed Raza', 'A+', '35201-1234567-1', 34, 'male', '0300-1112233'),
('Mariam Khan', 'B+', '35202-2345678-2', 29, 'female', '0301-2223344'),
('Usman Javed', 'O+', '35203-3456789-3', 42, 'male', '0302-3334455'),
('Ayesha Saeed', 'AB+', '35204-4567890-4', 25, 'female', '0303-4445566'),
('Hassan Ali', 'A-', '35205-5678901-5', 38, 'male', '0304-5556677'),
('Zara Rehman', 'B-', '35206-6789012-6', 31, 'female', '0305-6667788'),
('Talha Shah', 'O-', '35207-7890123-7', 36, 'male', '0306-7778899'),
('Fatima Aslam', 'AB-', '35208-8901234-8', 27, 'female', '0307-8889900'),
('Samiullah Tariq', 'A+', '35209-9012345-9', 40, 'male', '0308-9990011'),
('Hiba Nawaz', 'B+', '35210-0123456-0', 23, 'female', '0309-0001122'),
('Noman Khalid', 'O+', '35211-6543210-1', 45, 'male', '0310-1112234'),
('Iqra Zafar', 'AB+', '35212-7654321-2', 30, 'female', '0311-2223345'),
('Shahbaz Mirza', 'A-', '35213-8765432-3', 37, 'male', '0312-3334456'),
('Laiba Qureshi', 'B-', '35214-9876543-4', 28, 'female', '0313-4445567'),
('Adnan Yousuf', 'O-', '35215-0987654-5', 41, 'male', '0314-5556678'),
('Sana Gillani', 'AB-', '35216-1098765-6', 26, 'female', '0315-6667789'),
('Imran Sheikh', 'A+', '35217-2109876-7', 33, 'male', '0316-7778890'),
('Nimra Tariq', 'B+', '35218-3210987-8', 32, 'female', '0317-8889901'),
('Waqas Khan', 'O+', '35219-4321098-9', 39, 'male', '0318-9990012'),
('Hira Jameel', 'AB+', '35220-5432109-0', 24, 'female', '0319-0001123');
INSERT INTO Sponsor (Amount, Association, Patient_id) VALUES
(50000.00, 'Red Crescent Society', 1),
(30000.00, 'HealthCare Trust', 2),
(45000.00, 'Pak Blood Foundation', 3),
(25000.00, 'Helping Hands Org', 4),
(60000.00, 'Life Line NGO', 5),
(40000.00, 'BloodAid International', 6),
(55000.00, 'Cure Pakistan', 7),
(35000.00, 'Wellness Foundation', 8),
(50000.00, 'Naya Pakistan Health', 9),
(28000.00, 'Saaya Trust', 10),
(47000.00, 'Hope for Life', 11),
(38000.00, 'Helping Humanity', 12),
(52000.00, 'Shifa Foundation', 13),
(30000.00, 'MediFund Pakistan', 14),
(42000.00, 'Care and Cure Org', 15);
INSERT INTO Blood_Request (Requested_bloodtype, Donor_id) VALUES
('A+', 1),
('B+', 2),
('O+', 3),
('AB+', 4),
('A-', 5),
('B-', 6),
('O-', 7),
('AB-', 8),
('A+', 9),
('B+', 10),
('O+', 11),
('AB+', 12),
('A-', 13),
('B-', 14),
('O-', 15);
INSERT INTO Doctor (Doctor_name, Doctor_CNIC, Doctor_PhoneNo) VALUES
('Dr. Ahmed Raza', '35101-1234567-1', '0300-1112233'),
('Dr. Maria Khan', '35102-2345678-2', '0301-2223344'),
('Dr. Usman Tariq', '35103-3456789-3', '0302-3334455'),
('Dr. Ayesha Siddiqui', '35104-4567890-4', '0303-4445566'),
('Dr. Hassan Ali', '35105-5678901-5', '0304-5556677'),
('Dr. Zara Rehman', '35106-6789012-6', '0305-6667788'),
('Dr. Talha Shah', '35107-7890123-7', '0306-7778899'),
('Dr. Fatima Aslam', '35108-8901234-8', '0307-8889900'),
('Dr. Samiullah Tariq', '35109-9012345-9', '0308-9990011'),
('Dr. Hiba Nawaz', '35110-0123456-0', '0309-0001122'),
('Dr. Noman Khalid', '35111-6543210-1', '0310-1112234'),
('Dr. Iqra Zafar', '35112-7654321-2', '0311-2223345'),
('Dr. Shahbaz Mirza', '35113-8765432-3', '0312-3334456'),
('Dr. Laiba Qureshi', '35114-9876543-4', '0313-4445567'),
('Dr. Adnan Yousuf', '35115-0987654-5', '0314-5556678'),
('Dr. Sana Gillani', '35116-1098765-6', '0315-6667789'),
('Dr. Imran Sheikh', '35117-2109876-7', '0316-7778890'),
('Dr. Nimra Tariq', '35118-3210987-8', '0317-8889901'),
('Dr. Waqas Khan', '35119-4321098-9', '0318-9990012'),
('Dr. Hira Jameel', '35120-5432109-0', '0319-0001123');
INSERT INTO Treatment (Treatment_id,Duration, Medicine) VALUES
(1,'7 days', 'Paracetamol 500mg, 3 times a day'),
(2,'10 days', 'Amoxicillin 500mg, twice a day'),
(3,'5 days', 'Ibuprofen 200mg, as needed'),
(4,'14 days', 'Azithromycin 250mg, once daily'),
(5,'3 weeks', 'Metronidazole 400mg, thrice daily'),
(6,'1 month', 'Vitamin D supplements, once daily'),
(7,'10 days', 'Ciprofloxacin 500mg, twice daily'),
(8,'2 weeks', 'Omeprazole 20mg, before breakfast'),
(9,'5 days', 'Antihistamines and saline nasal spray'),
(10,'1 week', 'Loratadine 10mg, once daily'),
(11,'4 weeks', 'Insulin therapy as per sliding scale'),
(12,'6 days', 'Cough syrup + steam inhalation'),
(13,'12 days', 'Clarithromycin 500mg, twice a day'),
(14,'2 months', 'Iron supplements and folic acid'),
(15,'15 days', 'Hydroxychloroquine 200mg, with food');
INSERT INTO Medical_History (Patient_id, Medications, Surgeries, Past_illness) VALUES
(1, 'Paracetamol, Metformin', 'Appendectomy', 'Diabetes'),
(2, 'Lisinopril', 'None', 'Hypertension'),
(3, 'Insulin', 'Gallbladder removal', 'Type 1 Diabetes'),
(4, 'Cetirizine', 'Tonsillectomy', 'Asthma'),
(5, 'Ibuprofen', 'None', 'Migraine'),
(6, 'Levothyroxine', 'Thyroidectomy', 'Hypothyroidism'),
(7, 'Omeprazole', 'Hernia repair', 'Gastritis'),
(8, 'Salbutamol inhaler', 'None', 'Bronchitis'),
(9, 'Amoxicillin (as needed)', 'None', 'Frequent throat infections'),
(10, 'Iron supplements', 'C-section', 'Anemia'),
(11, 'Losartan', 'Knee surgery', 'High blood pressure'),
(12, 'Hydroxychloroquine', 'None', 'Rheumatoid arthritis'),
(13, 'Amlodipine', 'Angioplasty', 'Coronary artery disease'),
(14, 'Furosemide', 'None', 'Congestive heart failure'),
(15, 'Multivitamins', 'Dental surgery', 'Nutritional deficiency'),
(16, 'Warfarin', 'None', 'Blood clotting disorder'),
(17, 'Prednisone', 'Liver biopsy', 'Autoimmune hepatitis'),
(18, 'Metformin', 'None', 'Type 2 Diabetes'),
(19, 'Montelukast', 'Nasal polyp removal', 'Allergic rhinitis'),
(20, 'Propranolol', 'Brain tumor removal', 'Benign brain tumor');
INSERT INTO Worker (Worker_name, Worker_CNIC, Worker_age, Worker_gender, Worker_PhoneNo) VALUES
('Ali Ahmed', '35201-1234567-1', 32, 'male', '0300-1112233'),
('Sara Khan', '35202-2345678-2', 28, 'female', '0301-2223344'),
('Ahmed Raza', '35203-3456789-3', 40, 'male', '0302-3334455'),
('Mariam Siddiqui', '35204-4567890-4', 35, 'female', '0303-4445566'),
('Usman Ali', '35205-5678901-5', 30, 'male', '0304-5556677'),
('Zara Rehman', '35206-6789012-6', 25, 'female', '0305-6667788'),
('Bilal Shah', '35207-7890123-7', 45, 'male', '0306-7778899'),
('Hina Aslam', '35208-8901234-8', 33, 'female', '0307-8889900'),
('Tariq Javed', '35209-9012345-9', 38, 'male', '0308-9990011'),
('Fatima Iqbal', '35210-0123456-0', 26, 'female', '0309-0001122'),
('Noman Khalid', '35211-6543210-1', 41, 'male', '0310-1112234'),
('Shazia Qureshi', '35212-7654321-2', 29, 'female', '0311-2223345'),
('Imran Malik', '35213-8765432-3', 36, 'male', '0312-3334456'),
('Laiba Gul', '35214-9876543-4', 27, 'female', '0313-4445567'),
('Adnan Yousuf', '35215-0987654-5', 39, 'male', '0314-5556678'),
('Nida Mehmood', '35216-1098765-6', 31, 'female', '0315-6667789'),
('Faisal Baig', '35217-2109876-7', 34, 'male', '0316-7778890'),
('Sana Tariq', '35218-3210987-8', 32, 'female', '0317-8889901'),
('Waqas Khan', '35219-4321098-9', 37, 'male', '0318-9990012'),
('Hira Jameel', '35220-5432109-0', 28, 'female', '0319-0001123');
INSERT INTO Ward (Ward_name, Location, Doctor_id, manager_id) VALUES
('General Medicine', 'Block A, Floor 2', 1, 1),
('Pediatrics', 'Block B, Floor 3', 2, 2),
('Surgery', 'Block C, Floor 1', 3, 3),
('Cardiology', 'Block D, Floor 4', 4, 4),
('Orthopedics', 'Block E, Floor 5', 5, 5),
('Neurology', 'Block F, Floor 2', 6, 6),
('Gynecology', 'Block G, Floor 1', 7, 7),
('Emergency', 'Block H, Ground Floor', 8, 8),
('Radiology', 'Block I, Floor 3', 9, 9),
('Intensive Care Unit', 'Block J, Floor 6', 10, 10);
INSERT INTO Participation (Volunteer_id, Camp_id, Date) VALUES
(1, 1, '2025-05-01'),
(2, 2, '2025-05-02'),
(3, 3, '2025-05-03'),
(4, 4, '2025-05-04'),
(5, 5, '2025-05-05'),
(6, 6, '2025-05-06'),
(7, 7, '2025-05-07'),
(8, 8, '2025-05-08'),
(9, 9, '2025-05-09'),
(10, 10, '2025-05-10'),
(11, 11, '2025-05-11'),
(12, 12, '2025-05-12'),
(13, 13, '2025-05-13'),
(14, 14, '2025-05-14'),
(15, 15, '2025-05-15');
INSERT INTO Donor_BloodCamp (Donor_id, Camp_id, Date) VALUES
(1, 1, '2025-05-01'),
(2, 2, '2025-05-02'),
(3, 3, '2025-05-03'),
(4, 4, '2025-05-04'),
(5, 5, '2025-05-05'),
(6, 6, '2025-05-06'),
(7, 7, '2025-05-07'),
(8, 8, '2025-05-08'),
(9, 9, '2025-05-09'),
(10, 10, '2025-05-10'),
(11, 11, '2025-05-11'),
(12, 12, '2025-05-12'),
(13, 13, '2025-05-13'),
(14, 14, '2025-05-14'),
(15, 15, '2025-05-15');
INSERT INTO Donor_Patient (Donor_id, Patient_id, Date) VALUES
(1, 1, '2025-05-01'),
(2, 2, '2025-05-02'),
(3, 3, '2025-05-03'),
(4, 4, '2025-05-04'),
(5, 5, '2025-05-05'),
(6, 6, '2025-05-06'),
(7, 7, '2025-05-07'),
(8, 8, '2025-05-08'),
(9, 9, '2025-05-09'),
(10, 10, '2025-05-10'),
(11, 11, '2025-05-11'),
(12, 12, '2025-05-12'),
(13, 13, '2025-05-13'),
(14, 14, '2025-05-14'),
(15, 15, '2025-05-15');
INSERT INTO Patient_Treatment (Patient_id, Doctor_id, Treatment_id, Date) VALUES
(1, 1, 1, '2025-05-01'),
(2, 2, 2, '2025-05-02'),
(3, 3, 3, '2025-05-03'),
(4, 4, 4, '2025-05-04'),
(5, 5, 5, '2025-05-05'),
(6, 6, 6, '2025-05-06'),
(7, 7, 7, '2025-05-07'),
(8, 8, 8, '2025-05-08'),
(9, 9, 9, '2025-05-09'),
(10, 10, 10, '2025-05-10'),
(11, 11, 11, '2025-05-11'),
(12, 12, 12, '2025-05-12'),
(13, 13, 13, '2025-05-13'),
(14, 14, 14, '2025-05-14'),
(15, 15, 15, '2025-05-15');
INSERT INTO Worker_Ward (Worker_id, Ward_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10);
INSERT INTO Qualification (Doctor_id, Experience, Education) VALUES
(1, 12, 'MBBS, FCPS'),
(2, 10, 'MBBS, MD'),
(3, 15, 'MBBS, DCP'),
(4, 8, 'MBBS, MRCP'),
(5, 18, 'MBBS, FRCS'),
(6, 5, 'MBBS, MMed'),
(7, 13, 'MBBS, MD (Cardiology)'),
(8, 9, 'MBBS, MS (Surgery)'),
(9, 14, 'MBBS, FCPS (Orthopedic)'),
(10, 7, 'MBBS, MSc (Neurology)'),
(11, 20, 'MBBS, MRCOG'),
(12, 3, 'MBBS, MCPS'),
(13, 11, 'MBBS, MD (Pediatrics)'),
(14, 16, 'MBBS, DM (Cardiology)'),
(15, 6, 'MBBS, PhD (Neurosurgery)'),
(16, 17, 'MBBS, MD (Internal Medicine)'),
(17, 4, 'MBBS, MS (Ophthalmology)'),
(18, 10, 'MBBS, FRCS (General Surgery)'),
(19, 19, 'MBBS, DM (Gastroenterology)'),
(20, 8, 'MBBS, MMed (Pathology)');
INSERT INTO Referral (Referrer_id, Referee_id) VALUES
(1, 2),
(1, 3),
(2, 4),
(2, 5),
(3, 6),
(3, 7),
(4, 8),
(5, 9),
(6, 10),
(7, 11),
(8, 12),
(9, 13),
(10, 14),
(11, 15),
(12, 13);
INSERT INTO Donor (Donor_name, Donor_bloodtype, Donor_CNIC, Donor_age, Donor_gender, Donor_PhoneNo)VALUES ('John Doe', 'O+', '12345-67890', 30, 'Male', '0300-1234597');
SELECT * FROM Donor where Donor_bloodtype = 'B+';
SELECT SUM(Number_of_Donations) FROM Donation_History;
SELECT avg(Donor_age) FROM Donor;
DELETE FROM Donor WHERE Donor_id = 1;
DELETE FROM Donation_History WHERE Donor_id = 1;
SELECT COUNT(*) FROM Donor;
UPDATE Donor SET Donor_PhoneNo = '0321-7654321' WHERE Donor_id = 2;
UPDATE Qualification SET Experience = 12 WHERE Doctor_id = 1;
SELECT Doctor.Doctor_name, Qualification.Education FROM Doctor JOIN Qualification ON Doctor.Doctor_id = Qualification.Doctor_id;
SELECT d.Donor_id, d.Donor_name, dh.Last_donation, dh.Number_of_donations FROM Donor d LEFT JOIN Donation_History dh ON d.Donor_id = dh.Donor_id;
SELECT bc.Camp_id, bc.Address, dbc.Donor_id, dbc.Date FROM Donor_BloodCamp dbc RIGHT JOIN Blood_Camp bc ON dbc.Camp_id = bc.Camp_id;
DELIMITER //
CREATE PROCEDURE GetDonorsByBloodType(IN bloodType VARCHAR(10))
BEGIN
    SELECT Donor_id, Donor_name, Donor_age, Donor_gender
    FROM Donor
    WHERE Donor_bloodtype = bloodType;
END //
DELIMITER ;
CALL GetDonorsByBloodType('A+');