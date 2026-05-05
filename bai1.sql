create database it202ss10bai1;
use it202ss10bai1;

CREATE TABLE Patients (
Patient_ID INT PRIMARY KEY,
Full_Name VARCHAR(100),
Age INT,
Room_Number INT,
HIV_Status VARCHAR(50),
Mental_Health_History VARCHAR(255)
);

-- Chèn một số dữ liệu
INSERT INTO Patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao Cường', 25, 103, 'Negative', 'None');

-- Tạo View bảo mật: Tạo View tên Reception_Patient_View chỉ chứa các cột: Patient_ID, Full_Name, Age, Room_Number.
create view Reception_Patient_View as
select Patient_ID, Full_Name, Age, Room_Number
from Patients
where Age > 0
with check option ; -- Sử dụng WITH CHECK OPTION để ngăn chặn các hành động UPDATE giá trị tuổi (Age) nhỏ hơn 0 thông qua View.

-- Thực hiện cập nhật tuổi hợp lệ (> 0) và không hợp lệ (< 0) để kiểm tra cơ chế bảo vệ của View.
select * from Reception_Patient_View;

-- Thực hiện cập nhật tuổi hợp lệ (> 0) và không hợp lệ (< 0) để kiểm tra cơ chế bảo vệ của View.
update Reception_Patient_View
set Age = 2
where Patient_ID = 1;

update Reception_Patient_View
set Age = -2
where Patient_ID = 1;