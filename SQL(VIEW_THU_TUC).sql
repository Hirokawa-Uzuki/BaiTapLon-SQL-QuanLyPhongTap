USE QuanLyPhongTap;
GO

/* ============================================================================
   PHẦN 1: BẢNG KHACH_HANG
   ============================================================================ */

-- 1.1. View: V_DanhSachKhachHang
IF OBJECT_ID('V_DanhSachKhachHang', 'V') IS NOT NULL DROP VIEW V_DanhSachKhachHang;
GO
CREATE VIEW V_DanhSachKhachHang AS
SELECT MaKH, TenKH, NgaySinh, (YEAR(GETDATE()) - YEAR(NgaySinh)) AS Tuoi, DiaChi, SDT
FROM KHACH_HANG;
GO

-- 1.2. Procedure: SP_ThemKhachHang
IF OBJECT_ID('SP_ThemKhachHang', 'P') IS NOT NULL DROP PROC SP_ThemKhachHang;
GO
CREATE PROC SP_ThemKhachHang
    @MaKH CHAR(10), @TenKH NVARCHAR(50), @NgaySinh DATE, @DiaChi NVARCHAR(100), @SDT VARCHAR(15)
AS
BEGIN
    IF EXISTS (SELECT * FROM KHACH_HANG WHERE MaKH = @MaKH)
        PRINT N'Lỗi: Mã khách hàng đã tồn tại!';
    ELSE
        INSERT INTO KHACH_HANG(MaKH, TenKH, NgaySinh, DiaChi, SDT)
        VALUES(@MaKH, @TenKH, @NgaySinh, @DiaChi, @SDT);
END;
GO

-- 1.3. Procedure: SP_SuaKhachHang
IF OBJECT_ID('SP_SuaKhachHang', 'P') IS NOT NULL DROP PROC SP_SuaKhachHang;
GO
CREATE PROC SP_SuaKhachHang
    @MaKH CHAR(10), @TenKH NVARCHAR(50), @DiaChi NVARCHAR(100), @SDT VARCHAR(15)
AS
BEGIN
    UPDATE KHACH_HANG SET TenKH = @TenKH, DiaChi = @DiaChi, SDT = @SDT WHERE MaKH = @MaKH;
END;
GO

-- 1.4. Procedure: SP_XoaKhachHang
IF OBJECT_ID('SP_XoaKhachHang', 'P') IS NOT NULL DROP PROC SP_XoaKhachHang;
GO
CREATE PROC SP_XoaKhachHang
    @MaKH CHAR(10)
AS
BEGIN
    DELETE FROM HOA_DON_DICH_VU WHERE MaKH = @MaKH;
    DELETE FROM DANG_KY_LOP WHERE MaKH = @MaKH;
    DELETE FROM LICH_SU_TAP_LUYEN WHERE MaKH = @MaKH;
    DELETE FROM KHACH_HANG WHERE MaKH = @MaKH;
END;
GO

/* ============================================================================
   PHẦN 2: BẢNG HUAN_LUYEN_VIEN
   ============================================================================ */

-- 2.1. View: V_DanhSachHLV
IF OBJECT_ID('V_DanhSachHLV', 'V') IS NOT NULL DROP VIEW V_DanhSachHLV;
GO
CREATE VIEW V_DanhSachHLV AS
SELECT MaHLV, TenHLV, ChuyenMon FROM HUAN_LUYEN_VIEN;
GO

-- 2.2. Procedure: SP_ThemHLV
IF OBJECT_ID('SP_ThemHLV', 'P') IS NOT NULL DROP PROC SP_ThemHLV;
GO
CREATE PROC SP_ThemHLV
    @MaHLV CHAR(10), @TenHLV NVARCHAR(50), @ChuyenMon NVARCHAR(50)
AS
BEGIN
    IF EXISTS (SELECT * FROM HUAN_LUYEN_VIEN WHERE MaHLV = @MaHLV)
        PRINT N'Lỗi: Mã HLV đã tồn tại!';
    ELSE
        INSERT INTO HUAN_LUYEN_VIEN VALUES(@MaHLV, @TenHLV, @ChuyenMon);
END;
GO

-- 2.3. Procedure: SP_SuaHLV
IF OBJECT_ID('SP_SuaHLV', 'P') IS NOT NULL DROP PROC SP_SuaHLV;
GO
CREATE PROC SP_SuaHLV
    @MaHLV CHAR(10), @TenHLV NVARCHAR(50), @ChuyenMon NVARCHAR(50)
AS
BEGIN
    UPDATE HUAN_LUYEN_VIEN SET TenHLV = @TenHLV, ChuyenMon = @ChuyenMon WHERE MaHLV = @MaHLV;
END;
GO

-- 2.4. Procedure: SP_XoaHLV
IF OBJECT_ID('SP_XoaHLV', 'P') IS NOT NULL DROP PROC SP_XoaHLV;
GO
CREATE PROC SP_XoaHLV
    @MaHLV CHAR(10)
AS
BEGIN
    DELETE FROM HUAN_LUYEN_VIEN WHERE MaHLV = @MaHLV;
END;
GO

/* ============================================================================
   PHẦN 3: BẢNG DICH_VU
   ============================================================================ */

-- 3.1. View: V_BangGiaDichVu
IF OBJECT_ID('V_BangGiaDichVu', 'V') IS NOT NULL DROP VIEW V_BangGiaDichVu;
GO
CREATE VIEW V_BangGiaDichVu AS
SELECT MaDV, TenDV, MoTa, DonGia FROM DICH_VU;
GO

-- 3.2. Procedure: SP_ThemDichVu
IF OBJECT_ID('SP_ThemDichVu', 'P') IS NOT NULL DROP PROC SP_ThemDichVu;
GO
CREATE PROC SP_ThemDichVu
    @MaDV CHAR(10), @TenDV NVARCHAR(50), @MoTa NVARCHAR(200), @DonGia DECIMAL(18,0)
AS
BEGIN
    INSERT INTO DICH_VU VALUES(@MaDV, @TenDV, @MoTa, @DonGia);
END;
GO

-- 3.3. Procedure: SP_SuaGiaDichVu
IF OBJECT_ID('SP_SuaGiaDichVu', 'P') IS NOT NULL DROP PROC SP_SuaGiaDichVu;
GO
CREATE PROC SP_SuaGiaDichVu
    @MaDV CHAR(10), @DonGiaMoi DECIMAL(18,0)
AS
BEGIN
    UPDATE DICH_VU SET DonGia = @DonGiaMoi WHERE MaDV = @MaDV;
END;
GO

-- 3.4. Procedure: SP_XoaDichVu
IF OBJECT_ID('SP_XoaDichVu', 'P') IS NOT NULL DROP PROC SP_XoaDichVu;
GO
CREATE PROC SP_XoaDichVu
    @MaDV CHAR(10)
AS
BEGIN
    DELETE FROM DICH_VU WHERE MaDV = @MaDV;
END;
GO

/* ============================================================================
   PHẦN 4: BẢNG LOP_HOC
   ============================================================================ */

-- 4.1. View: V_ChiTietLopHoc
IF OBJECT_ID('V_ChiTietLopHoc', 'V') IS NOT NULL DROP VIEW V_ChiTietLopHoc;
GO
CREATE VIEW V_ChiTietLopHoc AS
SELECT LH.MaLH, LH.TenLH, HLV.TenHLV AS GiaoVien, LH.ThoiGian, LH.MoTa
FROM LOP_HOC LH
JOIN HUAN_LUYEN_VIEN HLV ON LH.MaHLV = HLV.MaHLV;
GO

-- 4.2. Procedure: SP_ThemLopHoc
IF OBJECT_ID('SP_ThemLopHoc', 'P') IS NOT NULL DROP PROC SP_ThemLopHoc;
GO
CREATE PROC SP_ThemLopHoc
    @MaLH CHAR(10), @TenLH NVARCHAR(50), @MaHLV CHAR(10), @MoTa NVARCHAR(200), @ThoiGian NVARCHAR(50)
AS
BEGIN
    INSERT INTO LOP_HOC VALUES(@MaLH, @TenLH, @MaHLV, @MoTa, @ThoiGian);
END;
GO

-- 4.3. Procedure: SP_SuaLichLopHoc
IF OBJECT_ID('SP_SuaLichLopHoc', 'P') IS NOT NULL DROP PROC SP_SuaLichLopHoc;
GO
CREATE PROC SP_SuaLichLopHoc
    @MaLH CHAR(10), @ThoiGianMoi NVARCHAR(50)
AS
BEGIN
    UPDATE LOP_HOC SET ThoiGian = @ThoiGianMoi WHERE MaLH = @MaLH;
END;
GO

-- 4.4. Procedure: SP_XoaLopHoc
IF OBJECT_ID('SP_XoaLopHoc', 'P') IS NOT NULL DROP PROC SP_XoaLopHoc;
GO
CREATE PROC SP_XoaLopHoc
    @MaLH CHAR(10)
AS
BEGIN
    DELETE FROM LOP_HOC WHERE MaLH = @MaLH;
END;
GO

/* ============================================================================
   PHẦN 5: BẢNG LICH_SU_TAP_LUYEN
   ============================================================================ */

-- 5.1. View: V_NhatKyTapLuyen
IF OBJECT_ID('V_NhatKyTapLuyen', 'V') IS NOT NULL DROP VIEW V_NhatKyTapLuyen;
GO
CREATE VIEW V_NhatKyTapLuyen AS
SELECT LS.MaLichSu, KH.TenKH, HLV.TenHLV, LS.NgayTap, LS.LoaiBaiTap
FROM LICH_SU_TAP_LUYEN LS
JOIN KHACH_HANG KH ON LS.MaKH = KH.MaKH
JOIN HUAN_LUYEN_VIEN HLV ON LS.MaHLV = HLV.MaHLV;
GO

-- 5.2. Procedure: SP_ThemLichSuTap
IF OBJECT_ID('SP_ThemLichSuTap', 'P') IS NOT NULL DROP PROC SP_ThemLichSuTap;
GO
CREATE PROC SP_ThemLichSuTap
    @MaKH CHAR(10), @MaHLV CHAR(10), @LoaiBaiTap NVARCHAR(100)
AS
BEGIN
    INSERT INTO LICH_SU_TAP_LUYEN(MaKH, MaHLV, NgayTap, LoaiBaiTap)
    VALUES(@MaKH, @MaHLV, GETDATE(), @LoaiBaiTap);
END;
GO

-- 5.3. Procedure: SP_SuaBaiTap
IF OBJECT_ID('SP_SuaBaiTap', 'P') IS NOT NULL DROP PROC SP_SuaBaiTap;
GO
CREATE PROC SP_SuaBaiTap
    @MaLichSu INT, @BaiTapMoi NVARCHAR(100)
AS
BEGIN
    UPDATE LICH_SU_TAP_LUYEN SET LoaiBaiTap = @BaiTapMoi WHERE MaLichSu = @MaLichSu;
END;
GO

-- 5.4. Procedure: SP_XoaLichSuTap
IF OBJECT_ID('SP_XoaLichSuTap', 'P') IS NOT NULL DROP PROC SP_XoaLichSuTap;
GO
CREATE PROC SP_XoaLichSuTap
    @MaLichSu INT
AS
BEGIN
    DELETE FROM LICH_SU_TAP_LUYEN WHERE MaLichSu = @MaLichSu;
END;
GO

/* ============================================================================
   PHẦN 6: BẢNG DANG_KY_LOP
   ============================================================================ */

-- 6.1. View: V_DanhSachDangKy
IF OBJECT_ID('V_DanhSachDangKy', 'V') IS NOT NULL DROP VIEW V_DanhSachDangKy;
GO
CREATE VIEW V_DanhSachDangKy AS
SELECT DK.MaDK, KH.TenKH, LH.TenLH, DK.NgayDangKy
FROM DANG_KY_LOP DK
JOIN KHACH_HANG KH ON DK.MaKH = KH.MaKH
JOIN LOP_HOC LH ON DK.MaLH = LH.MaLH;
GO

-- 6.2. Procedure: SP_ThemDangKy
IF OBJECT_ID('SP_ThemDangKy', 'P') IS NOT NULL DROP PROC SP_ThemDangKy;
GO
CREATE PROC SP_ThemDangKy
    @MaKH CHAR(10), @MaLH CHAR(10)
AS
BEGIN
    INSERT INTO DANG_KY_LOP(MaKH, MaLH, NgayDangKy)
    VALUES(@MaKH, @MaLH, CAST(GETDATE() AS DATE));
END;
GO

-- 6.3. Procedure: SP_ChuyenLop
IF OBJECT_ID('SP_ChuyenLop', 'P') IS NOT NULL DROP PROC SP_ChuyenLop;
GO
CREATE PROC SP_ChuyenLop
    @MaDK INT, @MaLHMoi CHAR(10)
AS
BEGIN
    UPDATE DANG_KY_LOP SET MaLH = @MaLHMoi WHERE MaDK = @MaDK;
END;
GO

-- 6.4. Procedure: SP_HuyDangKy
IF OBJECT_ID('SP_HuyDangKy', 'P') IS NOT NULL DROP PROC SP_HuyDangKy;
GO
CREATE PROC SP_HuyDangKy
    @MaDK INT
AS
BEGIN
    DELETE FROM DANG_KY_LOP WHERE MaDK = @MaDK;
END;
GO

/* ============================================================================
   PHẦN 7: BẢNG HOA_DON_DICH_VU
   ============================================================================ */

-- 7.1. View: V_ChiTietHoaDon
IF OBJECT_ID('V_ChiTietHoaDon', 'V') IS NOT NULL DROP VIEW V_ChiTietHoaDon;
GO
CREATE VIEW V_ChiTietHoaDon AS
SELECT HD.MaHD, KH.TenKH, DV.TenDV, HD.NgaySuDung, HD.SoLuong, DV.DonGia,
       (HD.SoLuong * DV.DonGia) AS ThanhTien
FROM HOA_DON_DICH_VU HD
JOIN KHACH_HANG KH ON HD.MaKH = KH.MaKH
JOIN DICH_VU DV ON HD.MaDV = DV.MaDV;
GO

-- 7.2. Procedure: SP_MuaDichVu
IF OBJECT_ID('SP_MuaDichVu', 'P') IS NOT NULL DROP PROC SP_MuaDichVu;
GO
CREATE PROC SP_MuaDichVu
    @MaKH CHAR(10), @MaDV CHAR(10), @SoLuong INT
AS
BEGIN
    INSERT INTO HOA_DON_DICH_VU(MaKH, MaDV, NgaySuDung, SoLuong)
    VALUES(@MaKH, @MaDV, GETDATE(), @SoLuong);
END;
GO

-- 7.3. Procedure: SP_SuaSoLuongDichVu
IF OBJECT_ID('SP_SuaSoLuongDichVu', 'P') IS NOT NULL DROP PROC SP_SuaSoLuongDichVu;
GO
CREATE PROC SP_SuaSoLuongDichVu
    @MaHD INT, @SoLuongMoi INT
AS
BEGIN
    UPDATE HOA_DON_DICH_VU SET SoLuong = @SoLuongMoi WHERE MaHD = @MaHD;
END;
GO

-- 7.4. Procedure: SP_XoaHoaDon
IF OBJECT_ID('SP_XoaHoaDon', 'P') IS NOT NULL DROP PROC SP_XoaHoaDon;
GO
CREATE PROC SP_XoaHoaDon
    @MaHD INT
AS
BEGIN
    DELETE FROM HOA_DON_DICH_VU WHERE MaHD = @MaHD;
END;
GO

PRINT N'HOÀN TẤT: ĐÃ XÓA CŨ VÀ TẠO MỚI TOÀN BỘ THỦ TỤC VÀ VIEW.';
