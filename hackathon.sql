CREATE DATABASE HN_K25_CNTT1_LeVanAnh_003;
USE HN_K25_CNTT1_LeVanAnh_003;

-- 1, Tạo 4 bảng Users , Auction_Items , Bids , Winners với đúng cấu trúc, kiểu dữ liệu, khóa chính, khóa ngoại.
CREATE TABLE Users(
	user_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    account_type VARCHAR(50) NOT NULL,
    join_date DATE NOT NULL
);

CREATE TABLE Auction_Items (
	item_id VARCHAR(5) PRIMARY KEY,
    item_name VARCHAR(100) UNIQUE NOT NULL,
    category VARCHAR(50) NOT NULL,
    start_price DECIMAL(15,2) NOT NULL,
    end_time DATETIME NOT NULL,
    status VARCHAR(20)
);

CREATE TABLE Bids(
	bid_id INT PRIMARY KEY AUTO_INCREMENT,
    item_id VARCHAR(5) NOT NULL,
    user_id VARCHAR(5) NOT NULL,
    bid_amount DECIMAL(15,2) NOT NULL,
    bid_time DATETIME NOT NULL,
    FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Winners(
	winner_id INT PRIMARY KEY AUTO_INCREMENT,
    item_id VARCHAR(5) NOT NULL UNIQUE,
    user_id VARCHAR(5) NOT NULL,
    final_price DECIMAL(15,2) NOT NULL,
    win_date DATE NOT NULL,
    FOREIGN KEY (item_id) REFERENCES Auction_Items(item_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- 2. Thêm ràng buộc UNIQUE cho cặp (item_id, user_id) 
ALTER TABLE Bids
ADD CONSTRAINT UNIQUE(item_id, user_id);

-- 3. Chèn dữ liệu
INSERT INTO Users(user_id, full_name, email, phone, account_type, join_date)
VALUES
		('U01', 'Nguyễn Anh Quân', 'quan.na@gmail.com', '0912345678', 'Premium', '2025-01-10'),
        ('U02', 'Trần Minh Tú', 'tu.tm@gmail.com', '0987654321', 'Standard', '2025-02-15'),
        ('U03', 'Lê Thu Thủy', 'thuy.lt@gmail.com', '0978123456', 'Premium', '2025-03-20'),
        ('U04', 'Phạm Gia Bảo', 'bao.pg@gmail.com', '0909876543', 'Standard', '2025-04-12');
        
INSERT INTO Auction_Items(item_id, item_name, category, start_price, end_time, status ) 
VALUES 
		('I01', 'Rolex Datejust 1970', 'Jewelry', 50000000, '2025-11-20 20:00:00', 'Active'),
        ('I02', 'Tranh sơn dầu Phố Cổ', 'Art', 15000000, '2025-11-21 18:00:00', 'Active'),
        ('I03', 'Macbook Pro M3 Max', 'Tech', 35000000, '2025-11-15 10:00:00', 'Closed'),
        ('I04', 'Rượu vang đỏ 1990', 'Collectible', 10000000, '2025-12-05 21:00:00', 'Active');
        
INSERT INTO Bids(bid_id, item_id, user_id, bid_amount, bid_time)
VALUES
		(1, 'I01', 'U01', 55000000, '2025-11-10 09:00:00'),
        (2, 'I02', 'U02', 16000000, '2025-11-10 10:30:00'),
        (3, 'I01', 'U03', 60000000, '2025-11-11 14:00:00'),
        (4, 'I03', 'U04', 36000000, '2025-11-12 08:00:00'),
        (5, 'I02', 'U01', 17500000, '2025-11-12 15:20:00');
        
SELECT * FROM Users;
SELECT * FROM Auction_Items;
SELECT * FROM Bids;

-- 4. Sản phẩm 'I01' (Rolex) cực kỳ hot -> tăng giá khởi điểm (start_price) thêm 15%.
UPDATE Auction_Items
SET start_price = start_price * 1.15
WHERE item_id = 'I01';

-- 5. Cập nhật account_type của người dùng 'U02' thành 'VIP'.
UPDATE Users
SET account_type = 'VIP'
WHERE user_id = 'U02';

-- 6. Xóa tất cả các lượt trả giá (Bids) có số tiền nhỏ hơn 15,000,000.
DELETE FROM Bids
WHERE bid_amount < 15000000;

-- 7. Thêm ràng buộc cho cột bid_amount: số tiền trả giá phải lớn hơn 0.
ALTER TABLE Bids
ADD CONSTRAINT bid_amount CHECK ( bid_amount > 0 );

-- 8. Thiết lập giá trị mặc định cho cột status trong bảng Auction_Items là 'Active'.
ALTER TABLE Auction_Items
MODIFY status VARCHAR(20) DEFAULT 'Active';

-- 9. Thêm cột location (VARCHAR(100)) vào bảng Users sau khi tạo bảng.
ALTER TABLE Users
ADD COLUMN location VARCHAR(100);

-- 10.Liệt kê tất cả các sản phẩm thuộc danh mục 'Tech' hoặc 'Jewelry'.
SELECT * FROM Auction_Items
WHERE category IN ('Jewelry', 'Tech');

-- 11. Lấy thông tin full_name, email của những người dùng có tên chứa ký tự 'a'.
SELECT full_name, email FROM Users
WHERE full_name LIKE "%a%";

-- 12. Hiển thị danh sách các sản phẩm gồm item_id, item_name, end_time, sắp xếp theo end_time tăng dần.
SELECT item_id, item_name, end_time FROM Auction_Items
ORDER BY end_time;

-- 13. Lấy ra 3 sản phẩm có giá khởi điểm (start_price) cao nhất.
SELECT * FROM Auction_Items
ORDER BY start_price DESC
LIMIT 3;

-- 14. Hiển thị item_name, category từ bảng Auction_Items, bỏ qua sản phẩm đầu tiên và lấy 2 sản phẩm tiếp theo.
SELECT item_name, category FROM Auction_Items
LIMIT 2
OFFSET 1;

-- 15. Giảm giá khởi điểm 10% cho tất cả các sản phẩm có end_time diễn ra trong buổi sáng (trước 12:00).
UPDATE Auction_Items
SET start_price = start_price * 0.9
WHERE TIME (end_time) < '12:00:00';

SELECT * FROM Auction_Items;

-- 16. Chuyển đổi toàn bộ full_name của người dùng thành chữ in thường.
SELECT LOWER(full_name) FROM Users;

-- 17. Xóa tất cả sản phẩm có trạng thái 'Canceled' (nếu có) và xử lý ràng buộc khóa ngoại với bảng Bids.
DELETE FROM Bids
WHERE item_id IN (
     SELECT item_id FROM Auction_Items
	 WHERE status = 'Cancelled'
);

DELETE FROM Auction_Items
WHERE status = 'Cancelled';

-- 18. Hiển thị bid_id, full_name (người dùng), item_name (sản phẩm), bid_amount của các lượt trả giá cho sản phẩm đang ở trạng thái 'Active'.
SELECT bid_id, full_name , item_name, bid_amount FROM Bids b
INNER JOIN Users u
ON u.user_id = b.user_id

INNER JOIN Auction_Items a
ON a.item_id = b.item_id

WHERE status = 'Active';

-- 19. Liệt kê tất cả các sản phẩm (item_name) và danh sách người dùng đã trả giá cho nó. Hiển thị cả những sản phẩm chưa có lượt trả giá nào.
SELECT item_name, full_name FROM Auction_Items a

LEFT JOIN Bids b
ON a.item_id = b.item_id

LEFT JOIN Users u
ON u.user_id = b.user_id;

-- 20. Tính tổng số tiền trả giá (bid_amount) cho mỗi sản phẩm.
SELECT item_name, SUM(bid_amount) AS total FROM Auction_Items a
LEFT JOIN Bids b 
ON a.item_id = b.item_id
GROUP BY a.item_name;

-- 21. Thống kê số lượng sản phẩm mà mỗi người dùng đã tham gia đấu giá. Chỉ hiển thị những người tham gia từ 2 sản phẩm trở lên.
SELECT full_name, COUNT(b.item_id) AS so_luot FROM Auction_Items a

INNER JOIN Bids b
ON a.item_id = b.item_id

INNER JOIN Users u
ON u.user_id = b.user_id

GROUP BY full_name
HAVING so_luot >= 2 ;

-- 22.Lấy thông tin các lượt trả giá có số tiền (bid_amount) thấp hơn số tiền trả giá trung bình của toàn bộ sàn.
SELECT * FROM Bids b
WHERE bid_amount < (SELECT AVG(bid_amount) FROM Bids);

-- 23. Hiển thị full_name và account_type của những người dùng đã trả giá cho sản phẩm "Rolex Datejust 1970".
SELECT full_name, account_type FROM Bids b
INNER JOIN Users u
ON u.user_id = b.user_id

INNER JOIN Auction_Items a
ON a.item_id = b.item_id

WHERE item_name = "Rolex Datejust 1970";

-- 24. Liệt kê danh sách các sản phẩm có thời gian kết thúc đấu giá trong tháng 11 năm 2025.
SELECT * FROM Auction_Items
WHERE MONTH(end_time) = 11 AND YEAR(end_time) = 2025;

-- 25. Tìm người dùng đang dẫn đầu (trả giá cao nhất) cho mỗi sản phẩm.
SELECT b1.item_id, full_name, b1.bid_amount FROM Bids b1
INNER JOIN Users u
ON b1.user_id = u.user_id
WHERE b1.bid_amount = (
	SELECT MAX(b2.bid_amount) FROM Bids b2
    WHERE b2.item_id = b1.item_id
)