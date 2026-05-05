-- 1. PHÂN TÍCH: LỖ HỔNG KIẾN TRÚC KHI SỬ DỤNG LIMIT THIẾU MỆNH ĐỀ NEO GIỮ THỨ TỰ
-- Trong MySQL, dữ liệu trong một bảng được coi là một tập hợp không có thứ tự (unordered set).
-- Khi sử dụng LIMIT mà không có ORDER BY như trong image_f4d726.png, hệ thống sẽ trả về 5 dòng dữ liệu bất kỳ mà nó quét thấy trước tiên.
-- Kết quả này mang tính bất định (non-deterministic), phụ thuộc vào cách tối ưu hóa của bộ nhớ đệm hoặc thứ tự lưu trữ vật lý trên ổ đĩa.
-- Việc thiếu một "điểm neo" về thứ tự khiến danh sách hiển thị bị thay đổi ngẫu nhiên sau mỗi lần refresh, không đáp ứng được logic nghiệp vụ về thời gian.

-- 2. THỰC THI: CÂU LỆNH SQL ĐÁP ỨNG ĐÚNG NGHIỆP VỤ CỦA PRODUCT OWNER (PO)

-- Lấy thông tin tên nhà hàng và thời điểm khởi tạo
SELECT 
    restaurant_name, 
    created_at 
-- Truy xuất dữ liệu từ bảng Restaurants
FROM Restaurants
-- Sử dụng ORDER BY để neo giữ thứ tự dữ liệu dựa trên cột created_at.
-- Từ khóa DESC (Descending) đảm bảo sắp xếp từ mốc thời gian lớn nhất đến nhỏ nhất (mới nhất đến cũ nhất).
-- Đây là bước then chốt để xác định đúng đối tượng "nhà hàng mới lên sàn".
ORDER BY created_at DESC
-- Sau khi đã có danh sách được sắp xếp chuẩn xác, LIMIT 5 sẽ cắt lấy đúng 5 bản ghi đứng đầu.
-- Kết quả trả về sẽ luôn nhất quán là 5 nhà hàng có thời gian tạo gần đây nhất.
LIMIT 5;