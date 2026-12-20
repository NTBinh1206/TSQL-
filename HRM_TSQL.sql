
--DECLARE @LuongCoBan DECIMAL(15,2)
--DECLARE @PhuCap     DECIMAL(15,2)
--DECLARE @Thuong     DECIMAL(15,2)
--DECLARE @KhauTru    DECIMAL(15,2)
--DECLARE @ThucLinh   DECIMAL(15,2)

--SELECT 
--	@LuongCoBan = bl.LuongCoBan,
--	@PhuCap = bl.PhuCap,
--	@Thuong = bl.Thuong,
--	@KhauTru = bl.KhauTru
--FROM BANGLUONG bl
--WHERE bl.MaNV = 'NV0001' AND bl.Thang = 9 AND bl.Nam = 2026 ;
--SET @ThucLinh = @LuongCoBan + @PhuCap + @Thuong - @KhauTru;
--PRINT N'Lương thực lĩnh của NV0001: ' + Cast(@ThucLinh AS NVARCHAR(20))
--GO 
---- cau 2 : 
----Họ tên
----Lương cơ bản
----Tên phòng ban
--DECLARE @MaNV CHAR(6) = 'NV0002';
--DECLARE @HoTen NVARCHAR(100)
--DECLARE @LuongCoBan DECIMAL(15,2)
--DECLARE @MaPB  NVARCHAR(100)
--SELECT 
--	@HoTen = nv.HoTen,
--	@LuongCoBan = nv.LuongCoBan,
--	@MaPB = nv.MaPB
--FROM NHANVIEN nv
--INNER Join PHONGBAN pb
--ON nv.MaPB = pb.MaPB
--WHERE nv.MaNV = @MaNV 
--PRINT 'Nhan vien:' + @HoTen + Char(13) + 'Phong ban: ' + @MaPB  + Char(13) + 'Luong: ' + cast(@LuongCoBan as NVARCHAR(20))
--GO 
---- cau 3 
--DECLARE @MaNV CHAR(6) = 'NV0007';
--DECLARE @LuongCoBan DECIMAL(15,2);
--DECLARE @PhanLoai NVARCHAR(50)
--SELECT 
--@LuongCoBan = nv.LuongCoBan
--FROM NHANVIEN nv
--WHERE nv.MaNV = @MaNV 
--IF @LuongCoBan < 10000000 
--	SET @PhanLoai = 'Thu nhap thap'
--ELSE IF @LuongCoBan >= 10000000 AND @LuongCoBan < 20000000 
--	SET @PhanLoai = 'Thu nhap trung binh'
--ELSE IF @LuongCoBan >= 20000000
--	SET @PhanLoai = 'Thu nhap cao'

--PRINT N' Nhân viên: ' + @MaNV + Char(13) + N'Lương: ' + cast(@LuongCoBan AS NVARCHAR(20)) + Char(13) + N'Phân loại: ' + @PhanLoai 

----cau 4 : 
--DECLARE @MaNV CHAR(6) = 'NV0001';
--DECLARE @MaDA CHAR(6) = 'DA0003';
--DECLARE @MaPB CHAR(5) ;
--DECLARE @TenDA NVARCHAR(150)

--IF NOT EXISTS (
--	SELECT 1 FROM NHANVIEN nv
--	WHERE @MaNV = nv.MaNV
--) 
--	Print 'Nhan vien khong ton tai ';
--ELSE IF NOT EXISTS (
--	SELECT 1 FROM DUAN da
--	WHERE @MaDA = da.MaDA )
--	Print 'Du an khong ton tai ';

--ELSE IF EXISTS (
--	SELECT 1 FROM PHANCONG
--	WHERE MaNV = @MaNV AND MaDA = @MaDA )
--	Print 'Nhan vien da tham gia vao du an'
--ELSE 
--	Begin
--	INSERT INTO PHANCONG (MaNV , MaDA , NgayThamGia , SoGio , VaiTro )
--	VALUES ( @MaNV , @MaDA , '2026-05-24' , 6 , N'Nhân viên')
--	Print 'Phan cong thanh cong ';
--	END 
-- cau 5 : 
--MaNV
--HoTen
--NgaySinh
--Tuoi
--LuongCoBan
--XepLoaiLuong
DECLARE @MaNV CHAR(6)
DECLARE @HoTen NVARCHAR(100)
DECLARE @NgaySinh DATE 
DECLARE @Tuoi INT 
DECLARE @KetQua DECIMAL(4,2)
DECLARE @XepLoai NVARCHAR(30)

SELECT @MaNV = nv.MaNV , @HoTen = nv.HoTen , @NgaySinh = nv.NgaySinh , @Tuoi = DATEDIFF(YEAR , NgaySinh ,GETDATE() )  FROM NHANVIEN nv 
JOIN NHANVIEN_DAOTAO nvdt 
ON nv.KetQua  = nvdt.KetQua 
