# Hướng dẫn Đóng góp (Contributing Guide)

Cảm ơn bạn đã quan tâm đến việc đóng góp cho **DATABASE**! Mọi đóng góp từ sửa lỗi chính tả, cải thiện tài liệu đến tối ưu cấu trúc cơ sở dữ liệu hay truy vấn SQL đều rất được trân trọng.

## 1. Cách bắt đầu

1. **Fork** repository này về tài khoản GitHub của bạn.
2. **Clone** bản fork về máy cá nhân:
   ```bash
   git clone [https://github.com/](https://github.com/)<ten-tai-khoan-cua-ban>/DATABASE.git
   cd DATABASE

3. Tạo một **branch** mới cho tính năng hoặc bản sửa lỗi của bạn: 

```bash 
git checkout -b feature/ten-tinh-nang
# hoặc
git checkout -b fix/mo-ta-loi
``` 

## 2. Quy chuẩn đóng góp 

Dữ liệu nhạy cảm: Tuyệt đối không commit mật khẩu, khóa API, token hoặc dữ liệu cá nhân thật vào repository. Chỉ sử dụng dữ liệu mẫu (mock data) hoặc tệp .env.example.

Định dạng mã & truy vấn: Đảm bảo các script SQL, sơ đồ (schema) hoặc mã nguồn rõ ràng, nhất quán và có chú thích ngắn gọn đối với các logic phức tạp.

Commit message: Viết thông điệp commit ngắn gọn, rõ nghĩa theo cấu trúc gợi ý:

- feat: Thêm bảng, truy vấn hoặc tính năng mới.

- fix: Sửa lỗi schema, dữ liệu mẫu hoặc truy vấn.

- docs: Cập nhật tài liệu (README, hướng dẫn...).

- refactor: Tối ưu lại cấu trúc mà không làm thay đổi logic.

## 3. Gửi Pull Request 

1. Đẩy nhánh của bạn lên Github: 
```bash 
git push origin feature/ten-tinh-nang
``` 

2. Mở một Pull Request tới nhánh **main** của CodelikeC/DATABASE 

3. Mô tả rõ ràng:

- Bạn đã thay đổi những gì?

- Lý do thay đổi (nếu liên quan đến Issue nào đó, hãy gắn tag như Closes #12).

- Cách kiểm tra/chạy thử thay đổi của bạn.

## Báo cáo lỗi (Issue)

Nếu bạn phát hiện lỗi hoặc có ý tưởng cải tiến, vui lòng mở một Issue mới kèm theo mô tả chi tiết, các bước tái hiện lỗi và kết quả mong đợi.