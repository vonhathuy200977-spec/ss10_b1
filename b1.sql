CREATE DATABASE ss10_bt1;
USE ss10_bt1;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number VARCHAR(10),
    HIV_Status VARCHAR(20),
    Mental_Health_History VARCHAR(255)
);

INSERT INTO Patients
VALUES
(1, 'Nguyen Van A', 30, 'P101', 'Negative', 'None'),
(2, 'Tran Thi B', 45, 'P102', 'Positive', 'Anxiety'),
(3, 'Le Van C', 28, 'P103', 'Negative', 'None');

CREATE VIEW Reception_Patient_View AS
SELECT 
    Patient_ID, Full_Name, Age, Room_Number
FROM Patients
WITH CHECK OPTION;

UPDATE Reception_Patient_View
SET Age = 35
WHERE Patient_ID = 1;

SELECT *
FROM Reception_Patient_View;

UPDATE Reception_Patient_View
SET Age = 35
WHERE Patient_ID = 1;
