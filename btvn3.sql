CREATE DATABASE btvn3;
USE btvn3;
CREATE TABLE Bookings (
    user_id INT,
    status VARCHAR(20)
);
INSERT INTO Bookings VALUES
(1,'COMPLETED'),
(1,'CANCELLED'),
(1,'CANCELLED'),
(1,'CANCELLED'),
(1,'CANCELLED'),
(1,'CANCELLED'),
(1,'CANCELLED'),
(1,'COMPLETED'),
(1,'COMPLETED'),
(1,'PENDING'),
(1,'COMPLETED'),
(2,'COMPLETED'),
(2,'CANCELLED'),
(2,'COMPLETED'),
(2,'PENDING');
SELECT user_id,
       COUNT(*) tong_don,
       COUNT(IF(status = 'CANCELLED', 1, NULL)) don_huy
FROM Bookings
GROUP BY user_id
HAVING tong_don >= 10
   AND don_huy > 5;
-- em sẽ dùng IF để biến dòng có status='CANCELLED' thành 1 còn các dòng khác sẽ là NULL vì COUNT ko đếm NULL nên chỉ đếm các đơn bị hủy