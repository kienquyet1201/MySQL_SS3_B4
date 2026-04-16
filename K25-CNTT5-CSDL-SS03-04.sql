/* 2 giải pháp thao tác dữ liệu để xử lý bài toán này
	Giải pháp 1: Chuyển dữ liệu sang bảng lịch sử, Di chuyển các dòng có trạng thái Canceled sang một bảng riêng biệt (ví dụ: ORDERS_HISTORY).
	Giải pháp 2: Chia bảng ORDERS thành các phân vùng dựa trên trạng thái hoặc thời gian, giúp tách biệt vật lý dữ liệu cũ/hủy mà không làm thay đổi cấu trúc bảng.
	
    
    Tiêu chí					Giải pháp 1: AChuyển dữ liệu sang bảng lịch sử							Giải pháp 2: Chia bảng ORDERS
	Giải phóng dung lượng		Tốt. Có thể đưa bảng History sang ổ cứng rẻ tiền hoặc nén lại.			Trung bình. Chỉ tối ưu về mặt lưu trữ logic, file dữ liệu vẫn nằm trong DB.
	Tốc độ truy vấn	Rất nhanh. 	Bảng chính nhẹ hơn đáng kể vì dữ liệu hủy đã bị xóa bỏ hoàn toàn.		Nhanh. Query chỉ quét trên phân vùng cần thiết
	Tính vẹn toàn (Kế toán)		Đảm bảo. Dữ liệu vẫn tồn tại ở bảng History để đối soát khi cần.		Rất tốt. Dữ liệu vẫn nằm chung một thực thể bảng, dễ dàng báo cáo tổng hợp
	Độ phức tạp					Thấp. Dễ triển khai bằng các câu lệnh INSERT INTO...SELECT và DELETE.	Cao. Yêu cầu kiến thức về quản trị
*/
CREATE TABLE ORDERS_HISTORY (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18, 2),
    Status VARCHAR(20),
    IsDeleted BIT,
    ArchivedDate DATETIME DEFAULT NOW()
);

INSERT INTO ORDERS_HISTORY (OrderID, CustomerName, OrderDate, TotalAmount, Status, IsDeleted)
SELECT OrderID, CustomerName, OrderDate, TotalAmount, Status, IsDeleted
FROM ORDERS
WHERE Status = 'Canceled';

DELETE FROM ORDERS
WHERE Status = 'Canceled';