-- bài 1 
CREATE DATABASE session;
use session;

create table san_pham (
id INT PRIMARY KEY,
ten_san_pham Varchar(255),
danh_muc VARCHAR(100),
gia_ban INT,
so_luong_ton INT
);
  
  INSERT INTO san_pham(ten_san_pham, danh_muc, gia_ban, so_luong_ton)
  values
  (1, 'Laptop Dell XPS 13', 'Laptop', 28000000, 15),
(2, 'iPhone 14 Pro Max', 'Điện thoại', 32000000, 30),
(3, 'Bàn phím cơ Logitech', 'Phụ kiện', 2500000, 50),
(4, 'Laptop MacBook Air M2', 'Laptop', 29500000, 20),
(5, 'Samsung Galaxy S23 Ultra', 'Điện thoại', 26000000, 25),
(6, 'Chuột không dây Fuhlen', 'Phụ kiện', 450000, 100),
(7, 'Tai nghe Sony WH-1000XM5', 'Phụ kiện', 8500000, 40),
(8, 'Laptop HP Envy 15', 'Laptop', 24000000, 18);

SELECT * FROM san_pham
WHERE gia_ban between 20000000 and 30000000;

SELECT * FROM san_pham
WHERE ten_san_pham LIKE '%LAPTOP%';

SELECT COUNT(*) AS so_luong_phu_kien
from san_pham
WHERE danh_muc ='Phụ kiện';

SELECT * FROM san_pham
 ORDER BY gia_ban desc
 LIMIT 3;
 
 
 -- bài 2
 
 use session;
 
 CREATE TABLE sach(
 id INT PRIMARY KEY,
 trieu_de VARCHAR(255),
 tac_gia VARCHAR(255),
 the_loai VARCHAR(100),
 nam_xuat_ban INT,
 trang_thai VARCHAR(50)
 );
  
  INSERT INTO sach(tieu_de, tac_gia, the_loai, nam_xuat_ban, trang_thai)
  values
  (1, 'Dế Mèn phiêu lưu ký', 'Tô Hoài', 'Văn học', 1941, 'Có sẵn'),
(2, 'Cho tôi xin một vé đi tuổi thơ', 'Nguyễn Nhật Ánh', 'Văn học', 2008, 'Đã mượn'),
(3, 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 1936, 'Có sẵn'),
(4, 'Nhà giả kim', 'Paulo Coelho', 'Tiểu thuyết', 1988, 'Có sẵn'),
(5, 'Mắt biếc', 'Nguyễn Nhật Ánh', 'Văn học', 1990, 'Đã mượn'),
(6, 'Trên đường băng', 'Tony Buổi Sáng', 'Kỹ năng sống', 2015, 'Có sẵn'),
(7, 'Đắc nhân tâm', 'Dale Carnegie', 'Kỹ năng sống', 1936, 'Có sẵn');

SELECT * FROM sach
WHERE  tac_gia = 'Nguyễn Nhật Ánh';

SELECT * FROM sach
WHERE the_loai
IN ('VĂN HỌC') or ('TIỂU THUYẾT');

SELECT COUNT(*) AS so_luong_sach
FROM sach
WHERE trang_thai = 'Đã mượn';

SELECT * FROM sach
ORDER BY nam_xuat_ban asc
LIMIT 2;


-- bài 3
use session;

create table phim(
id INT PRIMARY KEY,
tieu_de VARCHAR(255),
dao_dien VARCHAR(255),
nam_phat_hanh INT,
the_loai VARCHAR(100),
diem_danh_gia DECIMAL(3, 1)
);

INSERT INTO phim(tieu_de, dao_dien, nam_phat_hanh, the_loai, diem_danh_gia)
VALUES
(1, 'Inception', 'Christopher Nolan', 2010, 'Khoa học viễn tưởng', 8.8),
(2, 'The Dark Knight', 'Christopher Nolan', 2008, 'Hành động', 9.0),
(3, 'Parasite', 'Bong Joon Ho', 2019, 'Tâm lý', 8.5),
(4, 'Mắt Biếc', 'Victor Vũ', 2019, 'Lãng mạn', 7.8),
(5, 'Interstellar', 'Christopher Nolan', 2014, 'Khoa học viễn tưởng', 8.6),
(6, 'Avengers: Endgame', 'Anthony Russo', 2019, 'Hành động', 8.4),
(7, 'Joker', 'Todd Phillips', 2019, 'Tâm lý', 8.4);

SELECT * FROM phim
WHERE dao_dien = 'Christopher Nolan';

SELECT * FROM phim
WHERE nam_phat_hanh BETWEEN 2010 AND 2019;

SELECT AVG (diem_danh_gia) AS diem_trung_binh
from bangphim;

SELECT *
FROM phim
ORDER BY diem_danh_gia DESC
LIMIT 3;


-- bài 4
CREATE TABLE mon_an (
    id INT PRIMARY KEY,
    ten_mon VARCHAR(255),
    danh_muc VARCHAR(100), 
    gia_tien INT,
    trang_thai_phuc_vu VARCHAR(50)
);
INSERT INTO mon_an (id, ten_mon, danh_muc, gia_tien, trang_thai_phuc_vu) VALUES
(1, 'Phở Bò Tái', 'Món chính', 50000, 'Đang phục vụ'),
(2, 'Cơm Gà Xối Mỡ', 'Món chính', 45000, 'Đang phục vụ'),
(3, 'Gỏi Cuốn Tôm Thịt', 'Khai vị', 30000, 'Đang phục vụ'),
(4, 'Bún Bò Huế', 'Món chính', 55000, 'Tạm ngưng'),
(5, 'Nước Cam Ép', 'Đồ uống', 25000, 'Đang phục vụ'),
(6, 'Chè Hạt Sen', 'Tráng miệng', 20000, 'Đang phục vụ'),
(7, 'Cà Phê Sữa Đá', 'Đồ uống', 22000, 'Đang phục vụ'),
(8, 'Bò Lúc Lắc', 'Món chính', 70000, 'Đang phục vụ');
SELECT *
FROM mon_an
WHERE danh_muc IN ('Món chính', 'Khai vị');

SELECT *
FROM mon_an
WHERE trang_thai_phuc_vu = 'Đang phục vụ'
ORDER BY gia_tien ASC
LIMIT 1;

SELECT *
FROM mon_an
WHERE ten_mon LIKE '%Bò%';

SELECT *
FROM mon_an
ORDER BY gia_tien ASC
LIMIT 3;

-- bài 5
CREATE TABLE don_hang (
    id_don_hang INT PRIMARY KEY,
    id_khach_hang INT,
    danh_muc VARCHAR(100),
    tong_tien INT,
    ngay_dat DATE,
    trang_thai VARCHAR(50)
);

INSERT INTO don_hang (id_don_hang, id_khach_hang, danh_muc, tong_tien, ngay_dat, trang_thai) VALUES
(1, 101, 'Dien tu', 15000000, '2023-01-15', 'Hoan thanh'),
(2, 102, 'Thoi trang', 2500000, '2023-01-20', 'Hoan thanh'),
(3, 101, 'Dien tu', 8000000, '2023-02-10', 'Hoan thanh'),
(4, 103, 'Gia dung', 5000000, '2023-02-12', 'Da huy'),
(5, 102, 'Thoi trang', 3000000, '2023-03-05', 'Hoan thanh'),
(6, 101, 'Gia dung', 4500000, '2023-03-08', 'Hoan thanh'),
(7, 104, 'Dien tu', 22000000, '2023-04-18', 'Hoan thanh'),
(8, 103, 'Thoi trang', 1800000, '2023-04-22', 'Hoan thanh'),
(9, 102, 'Dien tu', 12000000, '2022-12-10', 'Hoan thanh');

SELECT 
    id_khach_hang,
    SUM(tong_tien) AS tong_chi_tieu
FROM don_hang
GROUP BY id_khach_hang
ORDER BY tong_chi_tieu DESC;

SELECT 
    danh_muc,
    COUNT(*) AS so_luong_don
FROM don_hang
GROUP BY danh_muc;

SELECT id_khach_hang
FROM don_hang
GROUP BY id_khach_hang
HAVING COUNT(id_don_hang) > 1;

SELECT 
    danh_muc,
    SUM(tong_tien) AS tong_doanh_thu
FROM don_hang
WHERE trang_thai = 'Hoan thanh'
GROUP BY danh_muc
HAVING SUM(tong_tien) > 10000000;

-- bài 6

CREATE TABLE nhat_ky_nguoi_dung (
    id_nhat_ky INT PRIMARY KEY,
    id_nguoi_dung INT,
    id_bai_viet INT,
    chuyen_muc VARCHAR(100),
    thoi_gian_doc_giay INT,
    ngay_ghi_nhat_ky DATE
);

INSERT INTO nhat_ky_nguoi_dung (id_nhat_ky, id_nguoi_dung, id_bai_viet, chuyen_muc, thoi_gian_doc_giay, ngay_ghi_nhat_ky) VALUES
(1, 1, 101, 'Lap trinh', 300, '2023-10-01'),
(2, 2, 102, 'Thiet ke', 180, '2023-10-01'),
(3, 1, 103, 'Lap trinh', 450, '2023-10-02'),
(4, 3, 104, 'Bao mat', 600, '2023-10-03'),
(5, 2, 101, 'Lap trinh', 240, '2023-10-03'),
(6, 1, 104, 'Bao mat', 500, '2023-10-04'),
(7, 4, 102, 'Thiet ke', 120, '2023-10-04'),
(8, 3, 101, 'Lap trinh', 320, '2023-10-05'),
(9, 2, 105, 'Thiet ke', 200, '2023-10-05');

SELECT 
    id_nguoi_dung,
    SUM(thoi_gian_doc_giay) AS tong_thoi_gian_doc
FROM nhat_ky_nguoi_dung
GROUP BY id_nguoi_dung
ORDER BY tong_thoi_gian_doc DESC;

SELECT 
    chuyen_muc,
    COUNT(*) AS so_luot_doc
FROM nhat_ky_nguoi_dung
GROUP BY chuyen_muc;

SELECT 
    id_bai_viet
FROM nhat_ky_nguoi_dung
GROUP BY id_bai_viet
HAVING COUNT(DISTINCT id_nguoi_dung) > 1;

SELECT 
    id_nguoi_dung,
    AVG(thoi_gian_doc_giay) AS thoi_gian_trung_binh
FROM nhat_ky_nguoi_dung
GROUP BY id_nguoi_dung
HAVING AVG(thoi_gian_doc_giay) > 350;


-- bài 7
CREATE TABLE giao_dich (
    id_giao_dich INT PRIMARY KEY,
    id_khach_hang INT,
    id_san_pham INT,
    ten_san_pham VARCHAR(255),
    danh_muc VARCHAR(100),
    so_luong INT,
    don_gia INT,
    ngay_giao_dich DATE,
    khu_vuc VARCHAR(100)
);

INSERT INTO giao_dich (id_giao_dich, id_khach_hang, id_san_pham, ten_san_pham, danh_muc, so_luong, don_gia, ngay_giao_dich, khu_vuc) VALUES
(1, 101, 1, 'Laptop A', 'Dien tu', 1, 20000000, '2023-01-15', 'Ha Noi'),
(2, 102, 2, 'Dien thoai B', 'Dien tu', 2, 15000000, '2023-02-20', 'TP.HCM'),
(3, 101, 3, 'Ao so mi C', 'Thoi trang', 5, 500000, '2023-03-10', 'Ha Noi'),
(4, 103, 1, 'Laptop A', 'Dien tu', 1, 20000000, '2023-03-12', 'Da Nang'),
(5, 102, 4, 'Quan jean D', 'Thoi trang', 3, 700000, '2023-04-05', 'TP.HCM'),
(6, 101, 2, 'Dien thoai B', 'Dien tu', 1, 15000000, '2023-05-08', 'Ha Noi'),
(7, 104, 5, 'Noi com dien E', 'Gia dung', 2, 2000000, '2023-05-18', 'TP.HCM'),
(8, 103, 3, 'Ao so mi C', 'Thoi trang', 10, 500000, '2023-06-22', 'Da Nang'),
(9, 102, 1, 'Laptop A', 'Dien tu', 1, 21000000, '2023-07-10', 'TP.HCM'),
(10, 105, 6, 'May xay sinh to F', 'Gia dung', 1, 1500000, '2022-12-01', 'Ha Noi'),
(11, 101, 4, 'Quan jean D', 'Thoi trang', 2, 700000, '2023-08-15', 'Ha Noi');

SELECT 
    id_khach_hang,
    SUM(so_luong * don_gia) AS tong_chi_tieu_2023
FROM giao_dich
WHERE YEAR(ngay_giao_dich) = 2023
GROUP BY id_khach_hang
HAVING SUM(so_luong * don_gia) > 30000000;

SELECT 
    khu_vuc,
    SUM(so_luong) AS tong_so_luong,
    SUM(so_luong * don_gia) AS tong_doanh_thu
FROM giao_dich
WHERE ten_san_pham = 'Laptop A'
GROUP BY khu_vuc
HAVING SUM(so_luong) >= 1;

SELECT 
    danh_muc,
    AVG(so_luong * don_gia) AS gia_tri_trung_binh
FROM giao_dich
WHERE khu_vuc = 'TP.HCM'
GROUP BY danh_muc
HAVING AVG(so_luong * don_gia) > 5000000;

SELECT 
    id_khach_hang
FROM giao_dich
WHERE YEAR(ngay_giao_dich) = 2023
GROUP BY id_khach_hang
HAVING COUNT(DISTINCT danh_muc) >= 2;

-- bài 8
SELECT 
    ten_giang_vien,
    SUM(gia_tien) AS tong_doanh_thu_q1
FROM ghi_danh
WHERE ngay_ghi_danh BETWEEN '2023-01-01' AND '2023-03-31'
GROUP BY ten_giang_vien
HAVING SUM(gia_tien) > 1000000;

SELECT
    ten_khoa_hoc,
    COUNT(*) AS so_luong_ghi_danh,
    (SUM(CASE WHEN trang_thai_hoan_thanh = 'Da hoan thanh' THEN 1 ELSE 0 END) * 100.0 
        / COUNT(*)) AS ty_le_hoan_thanh
FROM ghi_danh
GROUP BY ten_khoa_hoc
HAVING 
    COUNT(*) >= 2
    AND (SUM(CASE WHEN trang_thai_hoan_thanh = 'Da hoan thanh' THEN 1 ELSE 0 END) * 100.0 
        / COUNT(*)) < 50;

SELECT
    id_hoc_vien,
    COUNT(DISTINCT id_khoa_hoc) AS so_khoa_hoc_da_dang_ky,
    SUM(gia_tien) AS tong_chi_tieu
FROM ghi_danh
GROUP BY id_hoc_vien
HAVING 
    COUNT(DISTINCT id_khoa_hoc) >= 2
    AND SUM(gia_tien) > 1000000;

SELECT
    MONTH(ngay_ghi_danh) AS thang_ghi_danh,
    SUM(gia_tien) AS tong_doanh_thu
FROM ghi_danh
WHERE YEAR(ngay_ghi_danh) = 2023
GROUP BY MONTH(ngay_ghi_danh)
HAVING SUM(gia_tien) > 1000000
ORDER BY thang_ghi_danh ASC;



 
 
 