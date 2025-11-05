CREATE DATABASE test

CREATE TABLE HocVien (
    MaHV SERIAL PRIMARY KEY,
    TenHV VARCHAR(255) NOT NULL,
    Lop VARCHAR(3) NOT NULL
);

CREATE TABLE MonHoc (
    MaMH SERIAL PRIMARY KEY,
    TenMH VARCHAR(255) NOT NULL
);

CREATE TABLE BangDiem (
    MaHP SERIAL PRIMARY KEY,
    MaHV INT NOT NULL,
    MaMH INT NOT NULL,
    Diem FLOAT,
    HeSo INT,
    NamHoc INT,
    CONSTRAINT fk_hocvien FOREIGN KEY (MaHV) REFERENCES HocVien(MaHV) ON DELETE CASCADE,
    CONSTRAINT fk_monhoc FOREIGN KEY (MaMH) REFERENCES MonHoc(MaMH) ON DELETE CASCADE
);

-- Học viên
INSERT INTO HocVien (TenHV, Lop) VALUES
('Nguyen Van A', '7A1'),
('Tran Thi B', '7A1'),
('Le Van C', '7A1'),
('Pham Thi D', '7A2');

INSERT INTO MonHoc (TenMH) VALUES
('Toan'),
('Ly'),
('Hoa'),
('Van');

INSERT INTO BangDiem (MaHV, MaMH, Diem, HeSo, NamHoc) VALUES
(1, 1, 6, 2, 2026),
(1, 2, 4, 1, 2026),
(1, 3, 5, 1, 2026),
(2, 1, 3, 2, 2026),
(2, 2, 4, 1, 2026),
(2, 3, 5, 1, 2026),
(3, 1, 7, 2, 2026),
(3, 2, 8, 1, 2026),
(3, 3, 6, 1, 2026),
(4, 1, 9, 2, 2026),
(4, 2, 8, 1, 2026),
(4, 3, 7, 1, 2026);


--excercise 1
--excercise 2
SELECT 
    hv.MaHV,
    hv.TenHV,
    mh.TenMH,
    ROUND(SUM(bd.Diem * bd.HeSo)::numeric / SUM(bd.HeSo), 2) AS DiemTBMon
FROM BangDiem bd
JOIN HocVien hv ON bd.MaHV = hv.MaHV
JOIN MonHoc mh ON bd.MaMH = mh.MaMH
WHERE bd.NamHoc = 2026
GROUP BY hv.MaHV, hv.TenHV, mh.TenMH
HAVING SUM(bd.Diem * bd.HeSo) / SUM(bd.HeSo) < 5.0;e