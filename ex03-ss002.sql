-- Xác định các cột và kiểu dữ liệu cho bảng khách hàng và đơn hàng để đảm bảo tính liên kết thông qua khóa ngoại
-- Thiết lập ngày đặt hàng tự động và sắp xếp thứ tự tạo bảng để tránh lỗi vi phạm ràng buộc dữ liệu khi triển khai
-- Bảng CUSTOMERS Phải tạo trước để làm gốc,cần có customerid làm khóa chính

CREATE TABLE customers (
customerid int primary key,
fullname varchar(100)
);

CREATE TABLE orders (
orderid int primary key,
orderdate datetime default current_timestamp,
totalamount decimal(18, 2),
customerid int,
foreign key (customerid) references customers(customerid)
);