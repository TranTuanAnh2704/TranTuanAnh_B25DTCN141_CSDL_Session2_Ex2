CREATE DATABASE ss2_btvn_ex2;

USE ss2_btvn_ex2;

-- Thiếu ràng buộc NOT NULL ở cột Email: Vì hệ thống gửi mail không thể xử lý giá trị rỗng (NULL), dẫn đến Crash.

-- Thiếu ràng buộc CHECK ở cột Age: Vì tuổi không thể là số âm, cần giới hạn giá trị nhập vào lớn hơn 0.

DELETE FROM CUSTOMERS 
WHERE Email IS NULL OR Age <= 0;

ALTER TABLE CUSTOMERS 
ADD CONSTRAINT CK_Customer_Age CHECK (Age > 0);

ALTER TABLE CUSTOMERS 
MODIFY Email NVARCHAR(100) NOT NULL;
