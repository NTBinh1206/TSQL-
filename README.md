# TSQL-
DECLARE @LuongCoBan DECIMAL(15,2)
DECLARE @PhuCap     DECIMAL(15,2)
DECLARE @Thuong     DECIMAL(15,2)
DECLARE @KhauTru    DECIMAL(15,2)
DECLARE @ThucLinh   DECIMAL(15,2)

SELECT 
	@LuongCoBan = bl.LuongCoBan,
	@PhuCap = bl.PhuCap,
	@Thuong = bl.Thuong,
	@KhauTru = bl.KhauTru
FROM BANGLUONG bl
WHERE bl.MaNV = 'NV0001' AND bl.Thang = 9 AND bl.Nam = 2026 ;
SET @ThucLinh = @LuongCoBan + @PhuCap + @Thuong - @KhauTru;
PRINT N'Lương thực lĩnh của NV0001: ' + Cast(@ThucLinh AS NVARCHAR(20))
GO 
-- cau 2 : 
--Họ tên
--Lương cơ bản
--Tên phòng ban
DECLARE @MaNV CHAR(6) = 'NV0002';
DECLARE @HoTen NVARCHAR(100)
DECLARE @LuongCoBan DECIMAL(15,2)
DECLARE @MaPB  NVARCHAR(100)
SELECT 
	@HoTen = nv.HoTen,
	@LuongCoBan = nv.LuongCoBan,
	@MaPB = nv.MaPB
FROM NHANVIEN nv
INNER Join PHONGBAN pb
ON nv.MaPB = pb.MaPB
WHERE nv.MaNV = @MaNV 
PRINT 'Nhan vien:' + @HoTen + Char(13) + 'Phong ban: ' + @MaPB  + Char(13) + 'Luong: ' + cast(@LuongCoBan as NVARCHAR(20))
GO 
-- cau 3 
DECLARE @MaNV CHAR(6) = 'NV0007';
DECLARE @LuongCoBan DECIMAL(15,2);
DECLARE @PhanLoai NVARCHAR(50)
SELECT 
@LuongCoBan = nv.LuongCoBan
FROM NHANVIEN nv
WHERE nv.MaNV = @MaNV 
IF @LuongCoBan < 10000000 
	SET @PhanLoai = 'Thu nhap thap'
ELSE IF @LuongCoBan >= 10000000 AND @LuongCoBan < 20000000 
	SET @PhanLoai = 'Thu nhap trung binh'
ELSE IF @LuongCoBan >= 20000000
	SET @PhanLoai = 'Thu nhap cao'

PRINT N' Nhân viên: ' + @MaNV + Char(13) + N'Lương: ' + cast(@LuongCoBan AS NVARCHAR(20)) + Char(13) + N'Phân loại: ' + @PhanLoai 

cau 4 : 
DECLARE @MaNV CHAR(6) = 'NV0001';
DECLARE @MaDA CHAR(6) = 'DA0003';

IF EXISTs (
	SELECT 1 FROM NHANVIEN nv
	WHERE @MaNV = nv.MaNV
) 

Print 'Nhan vien ton tai '
ELSE IF (SELECT 1 FROM NHANVIEN nv
	WHERE @MaNV = nv.MaNV )
Print 'Nhan vien khong ton tai '

ELSE IF EXISTS (
	SELECT 1 FROM DUAN da
	WHERE @MaDA = da.MaDA 
)
Print'Du an ko ton tai ' 
ELSE
Print 'Du an  ton tai '

SELECT @MaNV = nv.MaNV . @MaDA = nv.MaDA From NHANVIEN nv 
INNER JOIN DUAN da
ON nv.MaDA = da.MaDA 
WHERE @MaDA IS NOT NULL AND @ MaNV = nv.MaNV 
PRINT 'Nhan vien da tham gia du an '
