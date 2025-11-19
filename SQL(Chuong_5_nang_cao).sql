/*
====================================================================
BÀI TẬP LỚN HỆ QUẢN TRỊ CSDL - ĐỀ TÀI: QUẢN LÝ PHÒNG TẬP
====================================================================
*/

-- Đảm bảo đang sử dụng đúng Database
USE QuanLyPhongTap;
GO

/* --------------------------------------------------------------------
5.1. CÀI ĐẶT CÁC CHỈ MỤC (INDEXES)
Mục đích: Tăng tốc độ tìm kiếm và truy vấn.
--------------------------------------------------------------------
*/

PRINT N'Dang tao Chi muc (Index) IX_KHACHHANG_TenKH...';
CREATE INDEX IX_KHACHHANG_TenKH 
ON KHACH_HANG(TenKH);
GO

PRINT N'Dang tao Chi muc (Index) IX_LICHSUTAPLUYEN_MaKH...';
CREATE INDEX IX_LICHSUTAPLUYEN_MaKH 
ON LICH_SU_TAP_LUYEN(MaKH);
GO

/* --------------------------------------------------------------------
5.2. KHUNG NHÌN (VIEWS)
Mục đích: Đơn giản hóa các câu lệnh JOIN phức tạp để xem báo cáo.
--------------------------------------------------------------------
*/

PRINT N'Dang tao Khung nhin (View) V_ThongTinDangKyLop...';
GO

CREATE VIEW V_ThongTinDangKyLop AS
SELECT 
    KH.TenKH AS N'Tên Khách Hàng',
    LH.TenLH AS N'Tên Lớp Học',
    HLV.TenHLV AS N'Tên HLV Dạy',
    DK.NgayDangKy AS N'Ngày Đăng Ký'
FROM DANG_KY_LOP AS DK
JOIN KHACH_HANG AS KH ON DK.MaKH = KH.MaKH
JOIN LOP_HOC AS LH ON DK.MaLH = LH.MaLH
JOIN HUAN_LUYEN_VIEN AS HLV ON LH.MaHLV = HLV.MaHLV;
GO

/* --------------------------------------------------------------------
5.3. THỦ TỤC LƯU TRỮ (STORED PROCEDURE)
Mục đích: Tra cứu lịch sử tập luyện của 1 khách hàng cụ thể.
--------------------------------------------------------------------
*/

PRINT N'Dang tao Thu tuc (Procedure) SP_TimKiemLichSuTap...';
GO

CREATE PROCEDURE SP_TimKiemLichSuTap 
    @MaKHCanTim CHAR(10)
AS
BEGIN
    -- Kiểm tra xem khách hàng có tồn tại không
    IF NOT EXISTS (SELECT * FROM KHACH_HANG WHERE MaKH = @MaKHCanTim)
    BEGIN
        PRINT N'Lỗi: Mã khách hàng ' + @MaKHCanTim + N' không tồn tại!'
        RETURN;
    END
    
    -- Truy vấn dữ liệu
    SELECT 
        LS.MaLichSu,
        KH.TenKH,
        HLV.TenHLV AS 'HLV Huong Dan',
        LS.NgayTap,
        LS.LoaiBaiTap
    FROM LICH_SU_TAP_LUYEN LS
    JOIN KHACH_HANG KH ON LS.MaKH = KH.MaKH
    JOIN HUAN_LUYEN_VIEN HLV ON LS.MaHLV = HLV.MaHLV
    WHERE LS.MaKH = @MaKHCanTim
    ORDER BY LS.NgayTap DESC;
END;
GO

/* --------------------------------------------------------------------
5.4. HÀM NGƯỜI DÙNG ĐỊNH NGHĨA (USER DEFINED FUNCTION)
Mục đích: Tính tổng số tiền dịch vụ mà 1 khách hàng đã chi tiêu.
--------------------------------------------------------------------
*/

PRINT N'Dang tao Ham (Function) F_TinhTongTienDichVu...';
GO

CREATE FUNCTION F_TinhTongTienDichVu (@MaKH CHAR(10))
RETURNS DECIMAL(18, 0)
AS
BEGIN
    DECLARE @TongTien DECIMAL(18, 0);
    
    -- Tính tổng tiền = Số lượng * Đơn giá
    SELECT @TongTien = SUM(ISNULL(HD.SoLuong, 0) * ISNULL(DV.DonGia, 0))
    FROM HOA_DON_DICH_VU HD
    JOIN DICH_VU DV ON HD.MaDV = DV.MaDV
    WHERE HD.MaKH = @MaKH;
    
    -- Nếu khách chưa mua gì thì trả về 0
    RETURN ISNULL(@TongTien, 0);
END;
GO

-- Sử dụng hàm trong câu lệnh SELECT để xem tổng tiền của tất cả khách
SELECT 
    MaKH, 
    TenKH, 
    dbo.F_TinhTongTienDichVu(MaKH) AS 'TongTienDichVu'
FROM KHACH_HANG;

/* --------------------------------------------------------------------
5.5. TRIGGER (BẪY LỖI)
Mục đích: Ngăn chặn việc nhập ngày tập ở tương lai.
--------------------------------------------------------------------
*/

PRINT N'Dang tao Trigger TG_KiemTraNgayTap...';
GO

CREATE TRIGGER TG_KiemTraNgayTap
ON LICH_SU_TAP_LUYEN
AFTER INSERT, UPDATE
AS
BEGIN
    -- Kiểm tra nếu có dòng dữ liệu nào vừa chèn/sửa mà Ngày tập > Ngày hiện tại
    IF EXISTS (SELECT * FROM inserted WHERE NgayTap > GETDATE())
    BEGIN
        PRINT N'Lỗi: Ngày tập luyện không được lớn hơn ngày hiện tại!';
        ROLLBACK TRANSACTION; -- Hủy bỏ thao tác chèn/sửa
    END
END;
GO

PRINT N'HOÀN THÀNH TẠO TẤT CẢ CÁC ĐỐI TƯỢNG CHƯƠNG 5.';
GO

/ ====================================================================
CÁC CÂU LỆNH KIỂM THỬ (TESTING SCRIPT)
Bạn có thể bôi đen từng cụm để chạy thử
====================================================================

-- 1. Kiểm tra View
PRINT N'--- 1. Ket qua View V_ThongTinDangKyLop: ---';
SELECT * FROM V_ThongTinDangKyLop;

-- 2. Kiểm tra Stored Procedure
PRINT N'--- 2. Ket qua Procedure SP_TimKiemLichSuTap (KH001): ---';
EXEC SP_TimKiemLichSuTap 'KH001';

-- 3. Kiểm tra Function
PRINT N'--- 3. Ket qua Function F_TinhTongTienDichVu: ---';
SELECT 
    MaKH, 
    TenKH, 
    dbo.F_TinhTongTienDichVu(MaKH) AS 'TongTienDichVu'
FROM KHACH_HANG;

-- 4. Kiểm tra Trigger (Gây lỗi)
PRINT N'--- 4. Kiem tra Trigger (Du kien se bao loi): ---';
INSERT INTO LICH_SU_TAP_LUYEN (MaKH, MaHLV, NgayTap, LoaiBaiTap)
VALUES ('KH001', 'HLV01', '2099-12-31', N'Tập thử Trigger');
GO
\