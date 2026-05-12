CREATE DATABASE SS10_BAI2_DB;
USE SS10_BAI2_DB;

CREATE TABLE Patients (
    Patient_ID INT PRIMARY KEY auto_increment,
    Full_Name VARCHAR(100),
    Age INT,
    Phone varchar (15) not null unique,
    Address varchar (100),
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(255)
);
DELIMITER //

CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('09', i),
            FLOOR(RAND()*100),
            'Ho Chi Minh City'
        );
        SET i = i + 1;
    END WHILE;
END //

DELIMITER ;

-- Gọi procedure để nạp dữ liệu
CALL SeedPatients();
select * from patients;
EXPLAIN ANALYZE 
select full_name from patients where phone = '0999';
 -- -> Table scan on patients  (cost=50299 rows=497618) (actual time=0.226..192 rows=500000 loops=1)
 -- Lúc chưa có index thì nó chạy tận 497618 rows -> Gây mất thời gian chạy hệ thống
 
CREATE INDEX idx_phone on Patients (phone);
EXPLAIN ANALYZE 
select full_name from patients where phone = '0999';
drop index idx_phone on patients;
-- -> Rows fetched before execution  (cost=0..0 rows=1) (actual time=100e-6..100e-6 rows=1 loops=1)
-- Khi có index thì nó chỉ chạy 1 row, Thời gian xử lý rất nhanh.
  