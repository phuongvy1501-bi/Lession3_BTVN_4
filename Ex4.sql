-- 1. Phân tích & Đề xuất giải pháp

-- Giải pháp 1 (Hard Delete): Sử dụng lệnh DELETE FROM ORDERS WHERE Status = 'Canceled'.

-- Hành động: Xóa sạch bản ghi khỏi ổ cứng ngay lập tức.

-- Giải pháp 2 (Soft Delete): Sử dụng lệnh UPDATE ORDERS SET IsDeleted = 1 WHERE Status = 'Canceled'.

-- Hành động: Không xóa thật, chỉ đánh dấu là "đã vào thùng rác" bằng cột cờ (flag) IsDeleted.
-- so sánh
-- Hard Delete (Xóa thật): Xóa sổ dữ liệu vĩnh viễn khỏi hệ thống bằng lệnh DELETE. Giúp giải phóng bộ nhớ nhưng không thể khôi phục lại được.

-- Soft Delete (Xóa mềm): Chỉ ẩn dữ liệu bằng một cột đánh dấu (ví dụ: is_deleted = 1) thông qua lệnh UPDATE. Giúp giữ lại lịch sử để kiểm tra và dễ dàng khôi phục, nhưng làm tốn dung lượng lưu trữ.
-- 1. Đảm bảo đang dùng đúng Database
USE myproject;

-- 2. Tạo bảng SHIPPERS (nếu chưa có)
CREATE TABLE IF NOT EXISTS SHIPPERS (
    ShipperID INT PRIMARY KEY AUTO_INCREMENT,
    ShipperName VARCHAR(255),
    Phone VARCHAR(20)
);

-- 3. Thêm dữ liệu (Dùng IGNORE để không bị lỗi trùng ID nếu chạy lại)
INSERT IGNORE INTO SHIPPERS (ShipperName, Phone)
VALUES 
    ('Giao Hàng Nhanh', '0901234567'),
    ('Viettel Post', '19008095');

-- 4. Kiểm tra kết quả
SELECT * FROM SHIPPERS;