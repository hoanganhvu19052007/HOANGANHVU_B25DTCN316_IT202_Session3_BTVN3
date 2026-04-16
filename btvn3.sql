-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
USE session3;
CREATE TABLE CUSTOMERS (
CustomerID INT PRIMARY KEY AUTO_INCREMENT,
FullName VARCHAR(100),
Email VARCHAR(100),
City VARCHAR(50),
LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
Status VARCHAR(20), -- Trạng thái tài khoản (Active, Locked ... )
Gender VARCHAR(10),
Date0fBirth DATE,
Points INT,
Address VARCHAR(255) 
);

-- 2. Dữ liệu mâu với các "Bay dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES
(N'Nguyen Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active' ),
-- Khách tiềm năng (hơn 6 tháng)
(N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active' ),
-- Mới mua (loại)
(N'Le Van C', NULL, N'Ha Noi', '2025-01-15', 'Active' ),
-- Loi: Không co Email
(N'Phạm Minh D', 'dpm@gmail.com', N'Ha Noi', '2024-12-01', 'Locked' ), 
-- Lôi: Tài khoản bị khóa
(N'Hoang An E', 'eha@gmail.com', N'TP HCM', '2025-03-01' , 'Active' );
-- Lỗi: Sai thành phố

-- input cần quét ở bàng customers, SELECT * sẽ gây lãng phí tài nguyên cũng như sai output
-- ouput cần trả ra cột tên và email
-- lọc những cột tên và emali thỏa mãn email not null, status = 'Active',city='Hà Nội'
SELECT FullName, Email FROM CUSTOMERS WHERE
 EMAIL IS NOT NULL 
AND Status = 'Active'
AND City = 'Hà Nội'
AND LastPurchaseDate <= '2026-04-01';
