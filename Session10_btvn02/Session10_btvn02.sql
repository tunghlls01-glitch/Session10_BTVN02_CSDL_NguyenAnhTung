CREATE DATABASE SS10_btvn02;
USE SS10_btvn02;

CREATE TABLE Patients (
	Patients_ID INT PRIMARY KEY AUTO_INCREMENT,
	Full_Name VARCHAR(100) NOT  NULL,
    Phone VARCHAR(15) NOT NULL,
    Age INT,
    Address TEXT NOT NULL
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE i <= 500000 DO
INSERT INTO Patients (Full_Name, Phone, Age, Address)
VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND( )*100), 'Ho Chi Minh City' );
SET i = i + 1;
END WHILE;
END //
DELIMITER ;

CALL SeedPatients();

-- đo lường 
EXPLAIN ANALYZE
SELECT Phone 
FROM Patients
WHERE Phone = '0901000';

-- tạo index
CREATE INDEX index_phone 
ON Patients(Phone);

/*
Nhận xét: 
Về tốc độ đọc có index nhanh hơn vì:
- khi không có index: phải duyệt qua toàn bộ dẫn đến truy vấn lâu
- có index: khi sử dụng cấu trúc index truy vấn nhanh hơn.
Về tốc độ ghi thì có index sẽ chậm hơn vì: 
Mỗi INSERT phải cập nhật index dẫn đến tốn bộ nhớ -> thời gian chậm hơn
- Index giúp tăng tốc độ đọc nhưng làm giảm tốc độ ghi
*/
