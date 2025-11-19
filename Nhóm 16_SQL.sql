-- 1. TẠO DATABASE
PRINT 'Dang tao Database...'
CREATE DATABASE QuanLyPhongTap;
GO
USE QuanLyPhongTap;
GO

-- =============================================================================
-- 2. TẠO CẤU TRÚC BẢNG (DDL)
-- =============================================================================

PRINT 'Dang tao bang KHACH_HANG...'
CREATE TABLE KHACH_HANG (
    MaKH CHAR(10) NOT NULL PRIMARY KEY,
    TenKH NVARCHAR(50) NOT NULL,
    NgaySinh DATE NULL,
    DiaChi NVARCHAR(100) NULL,
    SDT VARCHAR(15) NOT NULL UNIQUE
);

PRINT 'Dang tao bang HUAN_LUYEN_VIEN...'
CREATE TABLE HUAN_LUYEN_VIEN (
    MaHLV CHAR(10) NOT NULL PRIMARY KEY,
    TenHLV NVARCHAR(50) NOT NULL,
    ChuyenMon NVARCHAR(50) DEFAULT N'Thể hình'
);

-- BẢNG LOP_HOC 
PRINT 'Dang tao bang LOP_HOC (Da sua)...'
CREATE TABLE LOP_HOC (
    MaLH CHAR(10) NOT NULL PRIMARY KEY,
    TenLH NVARCHAR(50) NOT NULL,
    MaHLV CHAR(10) NOT NULL, 
    MoTa NVARCHAR(200) NULL,
    ThoiGian NVARCHAR(50) NULL,
    
    -- Nối Lớp học với Huấn luyện viên
    CONSTRAINT FK_LopHoc_HLV FOREIGN KEY (MaHLV) 
        REFERENCES HUAN_LUYEN_VIEN(MAHLV)
);

PRINT 'Dang tao bang DICH_VU...'
CREATE TABLE DICH_VU (
    MaDV CHAR(10) NOT NULL PRIMARY KEY,
    TenDV NVARCHAR(50) NOT NULL,
    MoTa NVARCHAR(200) NULL,
    DonGia DECIMAL(18, 0) NOT NULL CHECK (DonGia > 0)
);

PRINT 'Dang tao bang LICH_SU_TAP_LUYEN...'
CREATE TABLE LICH_SU_TAP_LUYEN (
    MaLichSu INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    MaKH CHAR(10) NOT NULL,
    MaHLV CHAR(10) NOT NULL,
    NgayTap DATETIME DEFAULT GETDATE(),
    LoaiBaiTap NVARCHAR(100) NULL,
    
    CONSTRAINT FK_LichSu_KhachHang FOREIGN KEY (MaKH) REFERENCES KHACH_HANG(MaKH),
    CONSTRAINT FK_LichSu_HLV FOREIGN KEY (MaHLV) REFERENCES HUAN_LUYEN_VIEN(MaHLV)
);

PRINT 'Dang tao bang DANG_KY_LOP...'
CREATE TABLE DANG_KY_LOP (
    MaDK INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    MaKH CHAR(10) NOT NULL,
    MaLH CHAR(10) NOT NULL,
    NgayDangKy DATE DEFAULT GETDATE(),
    
    CONSTRAINT FK_DangKy_KhachHang FOREIGN KEY (MaKH) REFERENCES KHACH_HANG(MaKH),
    CONSTRAINT FK_DangKy_LopHoc FOREIGN KEY (MaLH) REFERENCES LOP_HOC(MaLH)
);

PRINT 'Dang tao bang HOA_DON_DICH_VU...'
CREATE TABLE HOA_DON_DICH_VU (
    MaHD INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    MaKH CHAR(10) NOT NULL,
    MaDV CHAR(10) NOT NULL,
    NgaySuDung DATETIME DEFAULT GETDATE(),
    SoLuong INT DEFAULT 1 CHECK (SoLuong > 0),
    
    CONSTRAINT FK_HD_KhachHang FOREIGN KEY (MaKH) REFERENCES KHACH_HANG(MaKH),
    CONSTRAINT FK_HD_DichVu FOREIGN KEY (MaDV) REFERENCES DICH_VU(MaDV)
);
GO
PRINT 'DA TAO XONG CAU TRUC 7 BANG.';

-- =============================================================================
-- 3. CHÈN DỮ LIỆU MẪU (INSERT)
-- =============================================================================
PRINT 'Bat dau chen du lieu mau...'

-- 1. Chèn dữ liệu HUAN_LUYEN_VIEN
INSERT INTO HUAN_LUYEN_VIEN (MaHLV, TenHLV, ChuyenMon) VALUES 
('HLV01', N'Nguyễn Văn Tuấn', N'Bodybuilding'),
('HLV02', N'Trần Thị Mai', N'Yoga'),
('HLV03', N'Lê Quốc Bảo', N'Boxing'),
('HLV04', N'Phạm Thu Hương', N'Zumba'),
('HLV05', N'Hoàng Đức Anh', N'Cardio & HIIT');

-- 2. Chèn dữ liệu KHACH_HANG
INSERT INTO KHACH_HANG (MaKH, TenKH, NgaySinh, DiaChi, SDT) VALUES 
('KH001', N'Phạm Minh Khôi', '1995-05-12', N'Hà Nội', '0901234567'),
('KH002', N'Nguyễn Lan Anh', '1998-08-20', N'Hà Nội', '0912345678'),
('KH003', N'Trần Văn Hùng', '1990-02-15', N'Hưng Yên', '0987654321'),
('KH004', N'Lê Thị Bích', '2000-11-30', N'Hà Nam', '0933445566'),
('KH005', N'Vũ Đức Đam', '1988-07-10', N'Hà Nội', '0977889900'),
('KH006', N'Đỗ Mỹ Linh', '1999-01-01', N'Bắc Ninh', '0966778899'),
('KH007', N'Bùi Tiến Dũng', '1997-10-02', N'Thanh Hóa', '0911223344');

-- 3. Chèn dữ liệu LOP_HOC
INSERT INTO LOP_HOC (MaLH, TenLH, MaHLV, MoTa, ThoiGian) VALUES 
('LH001', N'Yoga Cơ bản', 'HLV02', N'Lớp Yoga cho người mới bắt đầu', N'06:00 - 07:00 (T2-4-6)'),
('LH002', N'Zumba Dance', 'HLV04', N'Nhảy Zumba đốt mỡ', N'18:00 - 19:00 (T3-5-7)'),
('LH003', N'Boxing Kỹ thuật', 'HLV03', N'Học kỹ thuật đấm bốc', N'19:00 - 20:00 (Tối T4)'),
('LH004', N'HIIT Cardio', 'HLV05', N'Cường độ cao ngắt quãng', N'17:30 - 18:30 (T2-6)'),
('LH005', N'Body Pump', 'HLV01', N'Tập tạ theo nhạc', N'18:30 - 19:30 (Tối T5)');

-- 4. Chèn dữ liệu DICH_VU
INSERT INTO DICH_VU (MaDV, TenDV, MoTa, DonGia) VALUES 
('DV001', N'Thuê khăn tắm', N'Khăn tắm cao cấp dùng 1 lần', 20000),
('DV002', N'Tủ đồ cá nhân', N'Thuê tủ đồ cố định theo tháng', 200000),
('DV003', N'Xông hơi', N'Xông hơi đá muối Himalaya', 150000),
('DV004', N'Nước uống Protein', N'Whey Protein sau tập', 50000),
('DV005', N'Đo chỉ số InBody', N'Phân tích chỉ số cơ thể', 100000);

-- 5. Chèn dữ liệu LICH_SU_TAP_LUYEN
INSERT INTO LICH_SU_TAP_LUYEN (MaKH, MaHLV, NgayTap, LoaiBaiTap) VALUES 
('KH001', 'HLV01', '2023-10-01 17:30:00', N'Tập ngực và tay sau'),
('KH002', 'HLV02', '2023-10-01 18:00:00', N'Yoga giãn cơ'),
('KH003', 'HLV03', '2023-10-02 19:00:00', N'Kỹ thuật đấm thẳng'),
('KH001', 'HLV01', '2023-10-03 17:30:00', N'Tập lưng và tay trước'),
('KH004', 'HLV04', '2023-10-03 18:00:00', N'Nhảy Zumba theo nhạc'),
('KH005', 'HLV01', '2023-10-04 06:00:00', N'Cardio chạy bộ'),
('KH002', 'HLV02', '2023-10-05 18:00:00', N'Yoga thăng bằng'),
('KH006', 'HLV05', '2023-10-06 17:00:00', N'HIIT cường độ cao'),
('KH001', 'HLV01', '2023-10-07 17:30:00', N'Tập chân (Leg day)'),
('KH003', 'HLV03', '2023-10-08 19:00:00', N'Sparring (Đấu tập)');

-- 6. Chèn dữ liệu DANG_KY_LOP 
INSERT INTO DANG_KY_LOP (MaKH, MaLH, NgayDangKy) VALUES 
('KH001', 'LH005', '2023-09-30'),
('KH002', 'LH001', '2023-10-01'),
('KH004', 'LH002', '2023-10-02'),
('KH003', 'LH003', '2023-10-05'),
('KH005', 'LH004', '2023-10-06'),
('KH006', 'LH001', '2023-10-07');

-- 7. Chèn dữ liệu HOA_DON_DICH_VU 
INSERT INTO HOA_DON_DICH_VU (MaKH, MaDV, SoLuong) VALUES 
('KH001', 'DV004', 1),
('KH002', 'DV001', 2),
('KH005', 'DV003', 1),
('KH001', 'DV001', 1),
('KH003', 'DV002', 1),
('KH004', 'DV005', 1);
GO

PRINT 'DA HOAN THANH VIEC CHEN DU LIEU MAU.';
-- =============================================================================
-- KIỂM TRA DỮ LIỆU ĐÃ CHÈN
-- =============================================================================
PRINT 'Kiem tra du lieu bang KHACH_HANG:'
SELECT * FROM KHACH_HANG;

PRINT 'Kiem tra du lieu bang HUAN_LUYEN_VIEN:'
SELECT * FROM HUAN_LUYEN_VIEN;

PRINT 'Kiem tra du lieu bang LOP_HOC:'
SELECT * FROM LOP_HOC;

PRINT 'Kiem tra du lieu bang DICH_VU:'
SELECT * FROM DICH_VU;

PRINT 'Kiem tra du lieu bang LICH_SU_TAP_LUYEN:'
SELECT * FROM LICH_SU_TAP_LUYEN;

PRINT 'Kiem tra du lieu bang DANG_KY_LOP:'
SELECT * FROM DANG_KY_LOP;

PRINT 'Kiem tra du lieu bang HOA_DON_DICH_VU:'
SELECT * FROM HOA_DON_DICH_VU;
GO
