# Default-Deny Boundaries

Tệp này xác lập nguyên tắc **mặc định từ chối** cho mọi thay đổi, truy vấn và tích hợp trong kho lưu trữ **DATABASE**. Mọi ngoại lệ phải có lý do kỹ thuật rõ ràng, được ghi nhận trong PR/ADR và vượt qua kiểm chứng tương ứng.

## 1. Quyền truy cập & thao tác dữ liệu
* **Mặc định từ chối** quyền `WRITE`, `UPDATE`, `DELETE`, `DROP`, `TRUNCATE` trên môi trường không phải sandbox/test.
* **Mặc định từ chối** truy cập chéo miền (cross-tenant / cross-schema) nếu không có chính sách phân quyền tường minh.
* **Mặc định từ chối** kết nối mạng ra bên ngoài (outbound network, webhook, telemetry) từ các script migration hoặc seed.

## 2. Schema & dữ liệu đầu vào
* **Mặc định từ chối** cột hoặc bảng chứa PII/dữ liệu nhạy cảm thật (CCCD, số điện thoại thật, email thật, mật khẩu, token, khóa API).
* **Mặc định từ chối** migration phá vỡ tương thích ngược (`DROP COLUMN`, đổi kiểu làm mất độ chính xác, xóa `FOREIGN KEY`) nếu thiếu kế hoạch chuyển đổi.
* **Mặc định từ chối** dữ liệu seed không có nguồn gốc hoặc thiếu ràng buộc toàn vẹn (`NOT NULL`, `CHECK`, `UNIQUE` khi cần).

## 3. Quy trình mở ngoại lệ (Exception Protocol)
1. Nêu rõ ranh giới nào đang bị từ chối và vì sao cần mở.
2. Đính kèm tác động bảo mật, hiệu năng và khả năng hoàn tác (rollback).
3. Thêm ít nhất một kịch bản kiểm chứng vào `Falsifiable-Test/` trước khi merge.