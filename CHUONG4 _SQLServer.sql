IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'WMS_Database')
BEGIN
    CREATE DATABASE WMS_Database;
END
GO

USE WMS_Database;
GO

IF OBJECT_ID('CHI_TIET_XUAT', 'U') IS NOT NULL DROP TABLE CHI_TIET_XUAT;
IF OBJECT_ID('PHIEU_XUAT', 'U') IS NOT NULL DROP TABLE PHIEU_XUAT;
IF OBJECT_ID('CHI_TIET_NHAP', 'U') IS NOT NULL DROP TABLE CHI_TIET_NHAP;
IF OBJECT_ID('PHIEU_NHAP', 'U') IS NOT NULL DROP TABLE PHIEU_NHAP;
IF OBJECT_ID('CUNG_CAP', 'U') IS NOT NULL DROP TABLE CUNG_CAP;
IF OBJECT_ID('NHA_CUNG_CAP', 'U') IS NOT NULL DROP TABLE NHA_CUNG_CAP;
IF OBJECT_ID('MAT_HANG', 'U') IS NOT NULL DROP TABLE MAT_HANG;
IF OBJECT_ID('VI_TRI_LUU_TRU', 'U') IS NOT NULL DROP TABLE VI_TRI_LUU_TRU;
IF OBJECT_ID('KHO_HANG', 'U') IS NOT NULL DROP TABLE KHO_HANG;
GO

-- tao bang 3nf
CREATE TABLE KHO_HANG (
    MaKho VARCHAR(20) PRIMARY KEY,
    TenKho NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(255),
    DungLuongLuuTruToiDa INT
);
GO

CREATE TABLE VI_TRI_LUU_TRU (
    MaViTri VARCHAR(20) PRIMARY KEY,
    MaKho VARCHAR(20),
    MoTaViTri NVARCHAR(255),
    DungLuongLuuTruKhaDung INT,
    FOREIGN KEY (MaKho) REFERENCES KHO_HANG(MaKho)
);
GO

CREATE TABLE MAT_HANG (
    MaHang VARCHAR(20) PRIMARY KEY,
    TenHang NVARCHAR(100) NOT NULL,
    LoaiHang NVARCHAR(50),
    GiaThanh DECIMAL(15, 2),
    DonViDoLuong NVARCHAR(20),
    MoTa NVARCHAR(MAX)
);
GO

CREATE TABLE NHA_CUNG_CAP (
    MaNhaCungCap VARCHAR(20) PRIMARY KEY,
    TenNhaCungCap NVARCHAR(100) NOT NULL,
    DiaChi NVARCHAR(255),
    Email VARCHAR(100),
    SoDienThoai VARCHAR(20)
);
GO

CREATE TABLE CUNG_CAP (
    MaNhaCungCap VARCHAR(20),
    MaHang VARCHAR(20),
    PRIMARY KEY (MaNhaCungCap, MaHang),
    FOREIGN KEY (MaNhaCungCap) REFERENCES NHA_CUNG_CAP(MaNhaCungCap),
    FOREIGN KEY (MaHang) REFERENCES MAT_HANG(MaHang)
);
GO

CREATE TABLE PHIEU_NHAP (
    MaPhieuNhap VARCHAR(20) PRIMARY KEY,
    MaNhaCungCap VARCHAR(20),
    NgayNhap DATE,
    FOREIGN KEY (MaNhaCungCap) REFERENCES NHA_CUNG_CAP(MaNhaCungCap)
);
GO

CREATE TABLE CHI_TIET_NHAP (
    MaPhieuNhap VARCHAR(20),
    MaHang VARCHAR(20),
    MaViTri VARCHAR(20),
    SoLuong INT NOT NULL,
    PRIMARY KEY (MaPhieuNhap, MaHang),
    FOREIGN KEY (MaPhieuNhap) REFERENCES PHIEU_NHAP(MaPhieuNhap),
    FOREIGN KEY (MaHang) REFERENCES MAT_HANG(MaHang),
    FOREIGN KEY (MaViTri) REFERENCES VI_TRI_LUU_TRU(MaViTri)
);
GO

CREATE TABLE PHIEU_XUAT (
    MaPhieuXuat VARCHAR(20) PRIMARY KEY,
    NgayXuat DATE,
    MucDichXuatKho NVARCHAR(255)
);
GO

CREATE TABLE CHI_TIET_XUAT (
    MaPhieuXuat VARCHAR(20),
    MaHang VARCHAR(20),
    SoLuong INT NOT NULL,
    PRIMARY KEY (MaPhieuXuat, MaHang),
    FOREIGN KEY (MaPhieuXuat) REFERENCES PHIEU_XUAT(MaPhieuXuat),
    FOREIGN KEY (MaHang) REFERENCES MAT_HANG(MaHang)
);
GO

-- du lieu mau
INSERT INTO KHO_HANG (MaKho, TenKho, DiaChi, DungLuongLuuTruToiDa) VALUES 
('K01', N'Kho Trung Tâm', N'123 QL1A, TP.HCM', 10000),
('K02', N'Kho Miền Bắc', N'456 QL5, Hà Nội', 5000);
GO

INSERT INTO VI_TRI_LUU_TRU (MaViTri, MaKho, MoTaViTri, DungLuongLuuTruKhaDung) VALUES 
('V01_K01', 'K01', N'Khu A - Tầng 1', 1000),
('V02_K01', 'K01', N'Khu B - Tầng 2', 2000),
('V01_K02', 'K02', N'Khu Điện lạnh', 500);
GO

INSERT INTO MAT_HANG (MaHang, TenHang, LoaiHang, GiaThanh, DonViDoLuong, MoTa) VALUES 
('MH01', N'Tủ lạnh Samsung', N'Điện máy', 15000000, N'Cái', N'Tủ lạnh Inverter 300L'),
('MH02', N'Tivi Sony 55 inch', N'Điện máy', 12000000, N'Cái', N'Tivi 4K HDR'),
('MH03', N'Laptop Dell XPS', N'Điện tử', 30000000, N'Cái', N'Core i7, 16GB RAM');
GO

INSERT INTO NHA_CUNG_CAP (MaNhaCungCap, TenNhaCungCap, DiaChi, Email, SoDienThoai) VALUES 
('NCC01', N'Công ty TNHH Samsung', N'KCN Yên Phong, Bắc Ninh', 'contact@samsung.vn', '024123456'),
('NCC02', N'Công ty TNHH Sony', N'Q1, TP.HCM', 'contact@sony.vn', '028123456');
GO

INSERT INTO CUNG_CAP (MaNhaCungCap, MaHang) VALUES 
('NCC01', 'MH01'),
('NCC02', 'MH02');
GO

INSERT INTO PHIEU_NHAP (MaPhieuNhap, MaNhaCungCap, NgayNhap) VALUES 
('PN001', 'NCC01', '2026-07-01'),
('PN002', 'NCC02', '2026-07-02');
GO

INSERT INTO CHI_TIET_NHAP (MaPhieuNhap, MaHang, MaViTri, SoLuong) VALUES 
('PN001', 'MH01', 'V01_K01', 50),
('PN002', 'MH02', 'V02_K01', 30);
GO

INSERT INTO PHIEU_XUAT (MaPhieuXuat, NgayXuat, MucDichXuatKho) VALUES 
('PX001', '2026-07-03', N'Chuyển hàng cho đại lý Nguyễn Kim'),
('PX002', '2026-07-04', N'Bán lẻ');
GO

INSERT INTO CHI_TIET_XUAT (MaPhieuXuat, MaHang, SoLuong) VALUES 
('PX001', 'MH01', 10),
('PX002', 'MH02', 5);
GO


-- Xem số lượng mặt hàng đang nằm ở các vị trí lưu trữ nào (qua phiếu nhập)
SELECT 
    h.TenHang, 
    ctn.SoLuong AS SoLuongNhap, 
    v.MoTaViTri, 
    k.TenKho
FROM CHI_TIET_NHAP ctn
JOIN MAT_HANG h ON ctn.MaHang = h.MaHang
JOIN VI_TRI_LUU_TRU v ON ctn.MaViTri = v.MaViTri
JOIN KHO_HANG k ON v.MaKho = k.MaKho;
GO

-- Liệt kê các phiếu xuất trong tháng 7 và mục đích xuất kho
SELECT 
    px.MaPhieuXuat, 
    px.NgayXuat, 
    px.MucDichXuatKho, 
    h.TenHang, 
    ctx.SoLuong 
FROM PHIEU_XUAT px
JOIN CHI_TIET_XUAT ctx ON px.MaPhieuXuat = ctx.MaPhieuXuat
JOIN MAT_HANG h ON ctx.MaHang = h.MaHang
WHERE MONTH(px.NgayXuat) = 7;
GO

-- Hiển thị thông tin nhà cung cấp và các mặt hàng họ cung cấp
SELECT 
    n.TenNhaCungCap, 
    h.TenHang, 
    h.LoaiHang
FROM NHA_CUNG_CAP n
JOIN CUNG_CAP cc ON n.MaNhaCungCap = cc.MaNhaCungCap
JOIN MAT_HANG h ON cc.MaHang = h.MaHang;
GO
