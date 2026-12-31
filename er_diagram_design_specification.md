# ER Diagram Design — Campus Skills Workshop Registration

Tài liệu thiết kế sơ đồ thực thể – mối quan hệ (ER Diagram) cho dự án **CS420 Introduction to Database Systems** (Monday Class). Thiết kế bám sát phần **1. Business Requirements** với 5 thực thể chính, sử dụng ký hiệu chân chim (Crow's Foot Notation).

---

## 1. Sơ đồ ER (Entity-Relationship Diagram)

*(GitHub sẽ tự động hiển thị sơ đồ trực quan bên dưới thông qua Mermaid)*

```mermaid
erDiagram
    ORGANIZER {
        int organizer_id PK "NOT NULL"
        varchar organizer_name "NOT NULL"
        varchar phone "NOT NULL"
    }

    VENUE {
        int venue_id PK "NOT NULL"
        varchar venue_name "NOT NULL"
        int seating_capacity "NOT NULL, CHECK (> 0)"
    }

    STUDENT {
        int student_id PK "NOT NULL"
        varchar student_name "NOT NULL"
        varchar email UK "NOT NULL, UNIQUE"
        varchar department "NOT NULL"
    }

    EVENT {
        int event_id PK "NOT NULL"
        varchar title "NOT NULL"
        datetime start_time "NOT NULL"
        int capacity "NOT NULL, CHECK (> 0)"
        varchar delivery_mode "NOT NULL, IN ('lab','studio','clinic')"
        int organizer_id FK "NOT NULL"
        int venue_id FK "NOT NULL"
    }

    REGISTRATION {
        int student_id PK,FK "NOT NULL"
        int event_id PK,FK "NOT NULL"
        datetime registered_at "NOT NULL"
        varchar status "NOT NULL, IN ('registered','cancelled')"
    }

    ORGANIZER ||--o{ EVENT : "organizes"
    VENUE ||--o{ EVENT : "hosts"
    STUDENT ||--o{ REGISTRATION : "makes"
    EVENT ||--o{ REGISTRATION : "receives"
```

---

## 2. Chi tiết các thực thể, thuộc tính và khóa (Entities, Attributes & Keys)

| Thực thể (Entity) | Khóa chính (PK) | Khóa phụ / Ngoại (UK / FK) | Thuộc tính khác (Attributes) | Ghi chú theo Business Requirements |
| :--- | :--- | :--- | :--- | :--- |
| **ORGANIZER** | `organizer_id` | — | `organizer_name`, `phone` | Định danh duy nhất, tên và 1 số điện thoại liên hệ chính. |
| **VENUE** | `venue_id` | — | `venue_name`, `seating_capacity` | Định danh duy nhất, tên địa điểm và sức chứa chỗ ngồi tối đa. |
| **STUDENT** | `student_id` | `email` (**UK**) | `student_name`, `department` | Mã sinh viên và email phải duy nhất (unique). Mỗi sinh viên thuộc 1 khoa. |
| **EVENT** | `event_id` | `organizer_id` (**FK**)<br>`venue_id` (**FK**) | `title`, `start_time`, `capacity`, `delivery_mode` | `capacity > 0`; `delivery_mode` chỉ nhận `lab`, `studio`, hoặc `clinic`. |
| **REGISTRATION** | `(student_id, event_id)`<br>*(Composite PK)* | `student_id` (**FK**)<br>`event_id` (**FK**) | `registered_at`, `status` | Mỗi sinh viên có tối đa 1 bản ghi/sự kiện. `status` là `registered` hoặc `cancelled`. Bản ghi hủy vẫn được giữ lại. |

---

## 3. Mối quan hệ, Bản số và Ràng buộc tham gia (Relationships, Cardinalities & Participation)

Sử dụng ký hiệu **Crow's Foot**:
- `||` : Bắt buộc đúng 1 (Mandatory One: min = 1, max = 1)
- `o{` : Tùy chọn nhiều (Optional Many: min = 0, max = N)

| Mối quan hệ | Cardinality (Bản số) | Participation (Tham gia) | Giải thích nghiệp vụ |
| :--- | :--- | :--- | :--- |
| **ORGANIZER** — *organizes* — **EVENT** | **1 : N** | `ORGANIZER`: Optional (0..N)<br>`EVENT`: Mandatory (1..1) | 1 người tổ chức có thể tổ chức 0 hoặc nhiều sự kiện. 1 sự kiện bắt buộc do đúng 1 người tổ chức. |
| **VENUE** — *hosts* — **EVENT** | **1 : N** | `VENUE`: Optional (0..N)<br>`EVENT`: Mandatory (1..1) | 1 địa điểm có thể diễn ra 0 hoặc nhiều sự kiện. 1 sự kiện bắt buộc diễn ra tại đúng 1 địa điểm. |
| **STUDENT** — *makes* — **REGISTRATION** | **1 : N** | `STUDENT`: Optional (0..N)<br>`REGISTRATION`: Mandatory (1..1) | 1 sinh viên có thể có 0 hoặc nhiều lượt đăng ký (hỗ trợ kiểm tra sinh viên chưa đăng ký). 1 lượt đăng ký bắt buộc thuộc về 1 sinh viên. |
| **EVENT** — *receives* — **REGISTRATION** | **1 : N** | `EVENT`: Optional (0..N)<br>`REGISTRATION`: Mandatory (1..1) | 1 sự kiện có thể có 0 hoặc nhiều lượt đăng ký (hỗ trợ kiểm tra sự kiện chưa có ai đăng ký). 1 lượt đăng ký bắt buộc gắn với 1 sự kiện. |

*(Mối quan hệ M:N giữa `STUDENT` và `EVENT` được phân rã thành hai mối quan hệ 1:N thông qua thực thể kết hợp `REGISTRATION` để lưu trữ `registered_at` và `status`.)*

---

## 4. Các ràng buộc toàn vẹn (Integrity Constraints)

### Áp dụng trực tiếp ở mức bảng/cột (MySQL `CHECK` / `UNIQUE` / `PK` / `FK`)
- `STUDENT.student_id` là `PRIMARY KEY`; `STUDENT.email` là `UNIQUE NOT NULL`.
- `VENUE.seating_capacity > 0`.
- `EVENT.capacity > 0`.
- `EVENT.delivery_mode IN ('lab', 'studio', 'clinic')`.
- `REGISTRATION` dùng khóa chính phức hợp `(student_id, event_id)` đảm bảo 1 sinh viên chỉ có tối đa 1 bản ghi cho mỗi sự kiện.
- `REGISTRATION.status IN ('registered', 'cancelled')`.

### Ràng buộc xuyên bảng / xuyên dòng (Cần giải thích trong Design Report)
Các quy tắc sau **không thể** ép buộc bằng `CHECK` constraint đơn giản trong MySQL 8.0 và cần được xử lý ở tầng ứng dụng/transaction (hoặc trigger nếu triển khai thực tế):
1. **Cross-table capacity rule:** `EVENT.capacity <= VENUE.seating_capacity` (sức chứa sự kiện không vượt quá sức chứa phòng).
2. **Venue time conflict:** Hai sự kiện khác nhau tại cùng một `venue_id` không được trùng khung giờ (`start_time`).
3. **Registration limit:** Số lượng bản ghi `REGISTRATION` có `status = 'registered'` của một sự kiện không được vượt quá `EVENT.capacity`.

---

## 5. Lưu ý khi xuất file nộp bài cuối cùng (`XX_er_diagram.pdf`)
- Theo quy định môn học, khi nộp chính thức trên Teams cần đổi tiền tố `XX` thành số thứ tự nhóm gồm 2 chữ số (ví dụ: `05_er_diagram.pdf`).
- Nếu dùng ảnh sơ đồ vẽ sẵn, cần đảm bảo độ tương phản chữ và nền rõ ràng trước khi xuất PDF.