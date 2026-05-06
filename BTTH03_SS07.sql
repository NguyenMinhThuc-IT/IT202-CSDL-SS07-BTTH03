-- Khởi tạo Database
CREATE DATABASE Retail_System;
USE Retail_System;

-- Bảng Cấp 3: Khu vực
CREATE TABLE Regions (
    ID INT PRIMARY KEY,
    RegionName VARCHAR(50)
);

-- Bảng Cấp 2: Cửa hàng
CREATE TABLE Stores (
    ID INT PRIMARY KEY,
    StoreName VARCHAR(100),
    RegionId INT,
    FOREIGN KEY (RegionId) REFERENCES Regions(ID)
);

-- Bảng Cấp 1: Nhân viên
CREATE TABLE Staffs (
    ID INT PRIMARY KEY,
    Name VARCHAR(100),
    StoreId INT,
    FOREIGN KEY (StoreId) REFERENCES Stores(ID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Regions VALUES (1, 'Miền Bắc'), (2, 'Miền Nam');
INSERT INTO Stores VALUES (101, 'CH Hà Nội', 1), (102, 'CH HCM', 2);
INSERT INTO Staffs VALUES (1001, 'Nguyen Van A', 101), (1002, 'Tran Thi B', 101), (1003, 'Le Van C', 102);

-- Truy vấn hoàn thiện 3 cấp
SELECT 
    s.Name 
FROM Staffs AS s
WHERE s.StoreId IN (
    -- Cấp 2: Lấy danh sách ID cửa hàng thuộc Miền Bắc
    SELECT st.ID 
    FROM Stores AS st
    WHERE st.RegionId IN (
        -- Cấp 3: Lấy ID của khu vực 'Miền Bắc'
        SELECT r.ID 
        FROM Regions AS r
        WHERE r.RegionName = 'Miền Bắc'
    )
);

