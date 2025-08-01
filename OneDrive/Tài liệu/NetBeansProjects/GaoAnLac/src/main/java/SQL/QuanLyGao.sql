/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Other/SQLTemplate.sql to edit this template
 */
/**
 * Author:  lengh
 * Created: Jul 4, 2025
 */
-- ==========================================
 
USE QuanLyGao;
GO
-- ==========================================
CREATE TABLE Users (
    Username NVARCHAR(50) PRIMARY KEY,
    Password NVARCHAR(50),
    Enabled BIT,
    Fullname NVARCHAR(100),
    Manager BIT
);

INSERT INTO Users(Username, Password, Enabled, Fullname, Manager) VALUES
('baonpts02017','789',1,N'Nguyyễn Phước Bảo',0),
('halnts02076','1234',1,N'Lê Ngọc Hà',1),
('khoivmts02197','456789',0,N'Lê Vũ Minh Khôi',0),
('linhnt02067','111111',1,N'Nguyễn Thị Linh',0),
('thaolntts02067','98765',1,N'Nguyễn Lê Thanh Thảo',0),
('truongpt02067','222222',1,N'Phạm Thành Trương',0);

-- ==========================================
-- B?ng LoaiGao (5 lo?i)
-- ==========================================
CREATE TABLE LoaiGao (
    MaLoai NVARCHAR PRIMARY KEY,
    TenLoai NVARCHAR(100)
);
DROP TABLE LoaiGao

INSERT INTO LoaiGao(MaLoai, TenLoai) VALUES
(1, N'Gạo Tẻ'),
(2, N'Gạo Nếp'),
(3, N'Gạo Lứt'),
(4, N'Gạo Nhật'),
(5, N'Nếp Than');

-- ==========================================
-- B?ng Gao (10 lo?i)
-- ==========================================
CREATE TABLE Gao (
    MaGao INT IDENTITY(1000, 1) PRIMARY KEY,
    TenGao NVARCHAR(100),
    XuatXu NVARCHAR(100),
    Gia FLOAT,
    DonViTinh NVARCHAR(20),
    SoLuongTon INT,
    MaLoai NVARCHAR FOREIGN KEY REFERENCES LoaiGao(MaLoai),
    GiamGia FLOAT -- phần trăm %
);

INSERT INTO Gao( TenGao, XuatXu, Gia, DonViTinh, SoLuongTon, MaLoai, GiamGia) VALUES
(N'Gạo ST25', N'Sóc Trăng', 25000, N'Kg', 100, 1, 10),        -- Gạo Tẻ
( N'Gạo Hương Lài', N'Đồng Tháp', 18000, N'Kg', 50, 1, 5),     -- Gạo Tẻ
( N'Gạo Tám Thơm', N'Hà Nội', 14000, N'Kg', 75, 1, 0.5),       -- Gạo Tẻ
( N'Gạo ST24', N'Sóc Trăng', 24000, N'Kg', 80, 1, 2),          -- Gạo Tẻ
( N'Gạo Nàng Hương', N'An Giang', 20000, N'Kg', 60, 2, 1.5),   -- Gạo Nếp
( N'Gạo Lứt Đỏ', N'Long An', 30000, N'Kg', 40, 3, 3),          -- Gạo Lứt
( N'Gạo Nhật', N'Nhật Bản', 50000, N'Kg', 30, 4, 7),           -- Gạo Nhật
( N'Nếp Than', N'Lào Cai', 35000, N'Kg', 20, 5, 0.8),          -- Nếp Than
( N'Gạo Hương Lài ĐB', N'Đồng Tháp', 21000, N'Kg', 90, 1, 4),  -- Gạo Tẻ
(N'Gạo Thơm ĐB', N'Tiền Giang', 27000, N'Kg', 70, 1, 2.5);    -- Gạo Tẻ

-- ==========================================
-- B?ng HoaDon
-- ==========================================
CREATE TABLE HoaDon (
    MaHD BIGINT NOT NULL IDENTITY(10000, 1), -- tự tăng từ 10000
    Username NVARCHAR(50) NOT NULL,
    ThoiGianVao DATETIME NOT NULL,
    ThoiGianRa DATETIME NULL,
    TrangThai INT NOT NULL,
    PRIMARY KEY(MaHD),
    FOREIGN KEY(Username) REFERENCES Users(Username) ON UPDATE CASCADE,
);
INSERT INTO HoaDon( Username, ThoiGianVao, ThoiGianRa, TrangThai) VALUES
('baonpts02017','2025-07-04 10:00:00','2025-07-04 10:30:00',0),
('halnts02076','2025-07-04 11:00:00','2025-07-04 11:45:00',1),
('khoivmts02197','2025-07-04 12:00:00','2025-07-04 12:30:00',2),
('linhnt02067','2025-07-04 13:00:00','2025-07-04 13:20:00',0),
('thaolntts02067','2025-07-04 14:00:00','2025-07-04 14:50:00',1),
('truongpt02067','2025-07-04 15:00:00','2025-07-04 15:30:00',2),
('halnts02076','2025-07-04 16:00:00','2025-07-04 16:25:00',0),
('baonpts02017','2025-07-04 17:00:00','2025-07-04 17:40:00',1),
('linhnt02067','2025-07-04 18:00:00','2025-07-04 18:20:00',2),
('thaolntts02067','2025-07-04 19:00:00','2025-07-04 19:50:00',0);

-- ==========================================
-- B?ng ChiTietHoaDon
-- ==========================================
CREATE TABLE ChiTietHoaDon (
    MaCT BIGINT NOT NULL IDENTITY(100000, 1), 
    MaHD BIGINT NOT NULL,
    MaGao INT NOT NULL,
    DonGia FLOAT NOT NULL,
    GiamGia FLOAT NOT NULL,
    SoLuong INT NOT NULL,
    PRIMARY KEY(MaCT),
    FOREIGN KEY(MaHD) REFERENCES HoaDon(MaHD) ON DELETE CASCADE,
    FOREIGN KEY(MaGao) REFERENCES Gao(MaGao) ON UPDATE CASCADE
);

INSERT INTO ChiTietHoaDon (MaHD, MaGao, DonGia, GiamGia, SoLuong) VALUES
(10000, 1000, 25000, 0, 2),
(10000, 1001, 18000, 500, 1),
(10001, 1002, 14000, 0, 3),
(10002, 1003, 24000, 1000, 2),
(10003, 1004, 20000, 0, 4),
(10004, 1005, 30000, 500, 1),
(10005, 1006, 50000, 0, 2),
(10006, 1007, 35000, 1000, 3),
(10007, 1008, 21000, 0, 1),
(10008, 1009, 27000, 500, 2);

-- ==========================================
-- Tạo bảng KhachHang
-- ==========================================
CREATE TABLE KhachHang (
    MaKH INT IDENTITY(100, 1) PRIMARY KEY,
    HoTen NVARCHAR(100),
    SoDT VARCHAR(20),
    DiaChi NVARCHAR(200),
    Email VARCHAR(100),
    NgayDangKy DATE
);

INSERT INTO KhachHang( HoTen, SoDT, DiaChi, Email, NgayDangKy) VALUES
( N'Nguyễn Văn An', '0901122334', N'Hà Nội', 'an@gmail.com', '2025-06-01'),
( N'Trần Thị Bình', '0911222333', N'Đà Nẵng', 'binh@gmail.com', '2025-06-05'),
( N'Lê Quốc Cường', '0922333444', N'HCM', 'cuong@gmail.com', '2025-06-10'),
( N'Phạm Thị Dung', '0933444555', N'Hải Phòng', 'dung@gmail.com', '2025-06-12'),
( N'Hồ Văn Em', '0944555666', N'Đắk Lắk', 'em@gmail.com', '2025-06-15'),
( N'Võ Thị Hoa', '0955666777', N'Bình Dương', 'hoa@gmail.com', '2025-06-18'),
( N'Đặng Minh Hùng', '0966777888', N'Cần Thơ', 'hung@gmail.com', '2025-06-20'),
( N'Trương Thanh Ích', '0977888999', N'Lâm Đồng', 'ich@gmail.com', '2025-06-22'),
( N'Ngô Văn Khoa', '0988999000', N'Nghệ An', 'khoa@gmail.com', '2025-06-25'),
( N'Bùi Thị Lan', '0999000111', N'Nam Định', 'lan@gmail.com', '2025-06-28');

-- ==========================================
-- Tạo bảng NhaCungCap
-- ==========================================
CREATE TABLE NhaCungCap (
    MaNCC INT IDENTITY(100, 1) PRIMARY KEY,
    TenNCC NVARCHAR(100),
    DiaChi NVARCHAR(200),
    SoDT VARCHAR(20),
    Email VARCHAR(100)
);

INSERT INTO NhaCungCap( TenNCC, DiaChi, SoDT, Email) VALUES
( N'Cty Gạo Sạch', N'Hà Nội', '0241234567', 'sach@gmail.com'),
( N'Gạo Miền Tây', N'Cần Thơ', '0292388888', 'mt@gmail.com'),
( N'Gạo Miền tây', N'Sóc Trăng', '0292666777', 'al@gmail.com'),
( N'Lúa Vàng', N'Đồng Tháp', '0272444555', 'lv@gmail.com'),
( N'Nhật Bản Import', N'HCM', '0282777333', 'nb@gmail.com'),
( N'VinaGao', N'Long An', '0272777888', 'vg@gmail.com'),
( N'Thanh Thanh', N'Bình Định', '0255666999', 'tt@gmail.com'),
( N'Gạo Sạch Lào Cai', N'Lào Cai', '0214666111', 'lc@gmail.com'),
( N'Gạo Organic', N'Lâm Đồng', '0263333444', 'go@gmail.com'),
( N'Quốc Tế Rice', N'Đà Nẵng', '0236777555', 'qt@gmail.com');

-- ==========================================
-- Tạo bảng PhieuNhap
-- ==========================================
CREATE TABLE PhieuNhap (
    MaPN INT IDENTITY(100, 1) PRIMARY KEY,
    NgayNhap DATE,
    MaNCC INT FOREIGN KEY REFERENCES NhaCungCap(MaNCC),
    GhiChu NVARCHAR(200),
    MaGao INT FOREIGN KEY REFERENCES Gao(MaGao),
    SoLuong INT,
    DonGiaNhap FLOAT
);
SELECT * FROM NhaCungCap
INSERT INTO PhieuNhap( NgayNhap, MaNCC, GhiChu, MaGao, SoLuong, DonGiaNhap) VALUES
( '2025-06-30', 100, N'Nhập ST25', 1000, 200, 23000),
( '2025-07-01', 101, N'Nhập Hương Lài', 1001, 150, 17000),
( '2025-07-01', 102, N'Nhập Tám Thơm', 1002, 180, 13000),
( '2025-07-02', 103, N'Nhập ST24', 1003, 100, 22000),
( '2025-07-02', 104, N'Nhập Nàng Hương', 1004, 90, 19000),
( '2025-07-03', 105, N'Nhập Lứt Đỏ', 1005, 120, 28000),
( '2025-07-03', 106, N'Nhập Nhật', 1006, 70, 48000),
( '2025-07-03', 107, N'Nhập Nếp Than', 1007, 60, 33000),
( '2025-07-04', 108, N'Nhập Hương Lài ĐB', 1008, 110, 20000),
('2025-07-04',109,N'Nhập Thơm ĐB', 1009, 130, 25000);

CREATE TABLE DonHang (
    MaDH INT IDENTITY(1,1) PRIMARY KEY,
    TenKH NVARCHAR(100),
    SDT NVARCHAR(20),
    DiaChi NVARCHAR(200),
    NgayDat DATE,
    MaGao INT, -- Liên k?t v?i b?ng GAO
    SoLuong INT,
    TrangThai NVARCHAR(50) DEFAULT N'Chờ xử lý'
);

INSERT INTO DonHang (TenKH, SDT, DiaChi, NgayDat, MaGao, SoLuong, TrangThai)
VALUES 
(N'Lê Văn An', '0912345678', N'Bình Thạnh, TP.HCM', '2025-07-24', 1000, 5, N'Chờ xử lý'),
(N'Nguyễn Thị Bích', '0987654321', N'Thanh Xuân, Hà N?i', '2025-07-23', 1003, 10, N'Đang giao'),
(N'Phạm Văn Hoa', '0901122334', N'Long An', '2025-07-22', 1002, 2, N'Đã giao');

