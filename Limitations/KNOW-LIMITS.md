# Known Limitations

Tài liệu này ghi nhận các giới hạn hiện tại của thiết kế **DATABASE** để tránh ngộ nhận về năng lực vận hành thực tế.

## 1. Kiến trúc & quy mô
* **Chưa tối ưu cho tải ghi siêu cao (write-heavy):** Thiết kế hiện tại ưu tiên tính nhất quán và khả năng đọc kiểm soát hơn thông lượng ghi đồng thời lớn.
* **Chưa có cơ chế đồng bộ đa vùng chủ động:** Không giả định active-active multi-region replication hoặc tự động dung hòa xung đột (CRDT/conflict resolution).
* **Giới hạn truy vấn phức tạp:** Các truy vấn lồng nhiều tầng hoặc tổng hợp lớn chưa được đảm bảo SLA độ trễ dưới mức mili-giây cố định.

## 2. Vận hành & phục hồi
* **Phụ thuộc kỷ luật migration:** Chưa có công cụ tự động phát hiện mọi drift giữa schema thực tế và mã nguồn nếu người đóng góp sửa tay ngoài luồng.
* **Khôi phục theo ngữ cảnh:** Script mẫu tập trung vào tính toàn vẹn cấu trúc; chiến lược RTO/RPO cụ thể phụ thuộc hạ tầng triển khai thực tế.

## 3. Nguyên tắc cập nhật
* Mọi giới hạn mới phát hiện qua benchmark hoặc sự cố phải được ghi vào đây kèm ngày phát hiện và phạm vi ảnh hưởng.
* Khi hạ một giới hạn, cần dẫn chứng bằng kết quả kiểm thử trong `Falsifiable-Test/`.