DROP DATABASE IF EXISTS `Session10`;
CREATE DATABASE `Session10`;
USE `Session10`;

CREATE TABLE `Patients`(
	`Patient_ID` INT PRIMARY KEY,
    `Full_Name` VARCHAR(100),
    `Age` INT,
    `Room_Number` INT,
    `HIV_Status` VARCHAR(50),
    `Mental_Heath_History` VARCHAR(225)
);

INSERT INTO `Patients` (`Patient_ID`, `Full_Name`, `Age`, `Room_Number`, `HIV_Status`, `Mental_Heath_History`)
VALUES
	(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
    (2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
    (3, 'Cao Cường', 25, 103, 'Negative', 'None');
    
CREATE OR REPLACE VIEW `Reception_Patient_View`
AS 
SELECT `Patient_ID`, `Full_Name`, `Age`, `Room_Number`
FROM `patients`
WHERE `Age` > 0
WITH CHECK OPTION;

SELECT * FROM `reception_patient_view`;

UPDATE `reception_patient_view`
SET `Age` = -1;

UPDATE `reception_patient_view`
SET `Age` = 99
WHERE `Patient_ID` = 1;

