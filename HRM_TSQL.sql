USE HRM_DB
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


SELECT nv.MaNV , nv.HoTen , nv.NgaySinh , DATEDIFF(YEAR , NgaySinh ,GETDATE() ) AS Tuoi , nv.LuongCoBan,
CASE 
	When LuongCoBan < 10000000 Then N'Thấp'
	When LuongCoBan >= 10000000 And LuongCoBan < 15000000 Then N'Trung bình'
	When LuongCoBan >= 15000000 And LuongCoBan < 20000000 Then N'Khá'
	When LuongCoBan >= 20000000 Then N'Cao'
	END AS XepLoaiNhanVien
FROM NHANVIEN nv 

-- cau 6 : 
--MaNV
--HoTen
--TenKhoa
--KetQua
--XepLoai

SELECT nv.MaNV , nv.HoTen , kdt.TenKhoa , nvdt.KetQua ,
CASE 
	WHEN KetQua < 5 THEN N'Không đạt'
	WHEN KetQua >= 5 and KetQua < 6.5 Then N'Trung bình'
	WHEN KetQua >=6.5 and KetQua < 8 Then N'Khá'
	WHEN KetQua >= 8 and KetQua < 9 Then N'Giỏi'
	When KetQua >= 9 Then N'Xuất sắc'
	End 
	AS XepLoai 
FROM NHANVIEN nv 
JOIN NHANVIEN_DAOTAO nvdt
ON nv.MaNV = nvdt.MaNV 
JOIN KHOADAOTAO kdt 
ON nvdt.MaKhoa = kdt.MaKhoa ;
UPDATE NHANVIEN_DAOTAO 
SET XepLoai = CASE 
	WHEN KetQua < 5 THEN N'Không đạt'
	WHEN KetQua >= 5 and KetQua < 6.5 Then N'Trung bình'
	WHEN KetQua >=6.5 and KetQua < 8 Then N'Khá'
	WHEN KetQua >= 8 and KetQua < 9 Then N'Giỏi'
	When KetQua >= 9 Then N'Xuất sắc'
End ;
--SELECT MaNV, MaKhoa, KetQua, XepLoai FROM NHANVIEN_DAOTAO;
-- cau 7 
DECLARE @LanTang INT = 0 
DECLARE @LuongTrungBinh DECIMAL(15,2)
DECLARE @LuongCaoNhat DECIMAL(15,2)
BEGIN TRAN 
	SELECT  @LuongTrungBinh = AVG(LuongCoBan) , @LuongCaoNhat = Max(LuongCoBan)  FROM NHANVIEN 
	WHILE @LuongTrungBinh < 18000000
	BEGIN 
		UPDATE NHANVIEN 
		Set LuongCoBan = LuongCoBan * 1.05 
		Set @LanTang = @LanTang +1;
		SELECT @LuongTrungBinh = AVG(LuongCoBan) , @LuongCaoNhat = Max(LuongCoBan) FROM NHANVIEN 
		Print N'Lần tăng:' + Cast(@LanTang AS NVARCHAR(20)) + char(10) + N'Lương trung bình:' + Cast(@LuongTrungBinh AS NVARCHAR(20)) + char(10) + N'Lương cao nhất:' + Cast(@LuongCaoNhat AS NVARCHAR(20))
		IF @LuongCaoNhat > 40000000 
			Break;
	END 
ROLLBACK TRAN 
-- cau 8 
BEGIN TRAN;
IF NOT EXISTS (
	SELECT 1 FROM NHANVIEN
	WHERE MaNV = 'NV0001'
)
BEGIN 
ROLLBACK TRAN ;
	Print N'Nhân viên không tồn tại';
END
ELSE IF NOT EXISTS
(
	SELECT 1 FROM PHONGBAN 
	WHERE MaPB = 'PB004'
)
BEGIN 
	ROLLBACK TRAN;
	PRINT N'Không tìm thấy phòng ban'
END
ELSE 
BEGIN
	UPDATE NHANVIEN 
	Set MaPB = 'PB004'
	WHERE MaNV = 'NV0001';
	IF @@ROWCOUNT = 1 
	BEGIN
		COMMIT TRAN ;
		Print N'Chuyển phòng thành công';
	END 
	ELSE 
	BEGIN
		ROLLBACK TRAN 
		PRINT N'Chuyển phòng không thành công - Transaction đã RollBack'
	END 
END 
