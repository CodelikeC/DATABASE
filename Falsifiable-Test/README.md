# Falsifiable Tests

Thư mục này chứa các tiêu chí và kịch bản nhằm **cố tình bác bỏ** thiết kế hiện tại của **DATABASE** (khác với unit test chỉ kiểm tra trường hợp chạy đúng kỳ vọng).

## 1. Tiêu chí bác bỏ (Falsification Criteria)
Một giả thuyết thiết kế trong repo bị coi là **bị bác bỏ** nếu xảy ra ít nhất một điều kiện sau:
* **Tính mô-đun schema:** Thêm một thực thể/miền mới bắt buộc sửa đổi phá vỡ trên 3 bảng cốt lõi hiện có.
* **Ranh giới phân quyền:** Một truy vấn hoặc vai trò không được cấp quyền vẫn đọc/ghi được bản ghi ngoài phạm vi.
* **Tính toàn vẹn dữ liệu:** Dữ liệu vi phạm ràng buộc miền vẫn lọt vào bảng chuẩn hóa mà không kích hoạt lỗi/cảnh báo.
* **Khả năng hoàn tác:** Một bản migration không thể rollback sạch trên bản sao dữ liệu mẫu.

## 2. Cấu trúc gợi ý
* `test_cases/` — Chứa các script `.sql`, `.py`, `.sh` tái hiện điểm gãy (edge cases, deadlock, injection cơ bản, tải đột biến).
* Quy ước đặt tên: `<ma-so>-<ten-gia-thuyet-bi-kiem-chung>.<ext>` (ví dụ: `FT-01-privilege-escalation.sql`).

## 3. Cách ghi nhận kết quả
Mỗi lần chạy kiểm thử bác bỏ, ghi lại tối thiểu:
1. **Giả thuyết bị kiểm chứng** & phiên bản/commit mục tiêu.
2. **Điều kiện tái hiện** (dữ liệu mẫu, cấu hình, lệnh chạy).
3. **Kết quả:** `PASS (chưa bị bác bỏ)` hoặc `FALSIFIED (đã bị bác bỏ)` + liên kết issue/PR xử lý.