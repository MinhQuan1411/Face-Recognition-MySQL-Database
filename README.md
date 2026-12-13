# Face Recognition – Cơ sở dữ liệu MySQL lưu người dùng, ảnh khuôn mặt và nhật ký nhận diện

Phần **cơ sở dữ liệu (MySQL)** cho hệ thống nhận diện khuôn mặt. Repo chứa 3 script SQL theo 3 giai đoạn thiết kế:
1. lưu thông tin người vận hành (Operator) và nhật ký mỗi lần camera nhận diện (FaceLog);
2. tách ảnh ra bảng riêng để **một người có nhiều ảnh**;
3. thêm điểm số/lượt chơi và bảng **nhân vật lịch sử** cho chế độ trò chơi "bạn giống nhân vật nào".

> **Quyền riêng tư:** bản gốc chứa họ tên, ngày sinh, địa chỉ và ảnh chân dung của 5 thành viên nhóm. Trong repo này **toàn bộ đã được thay bằng dữ liệu mẫu giả** (`Nguyen Van A`… `Hoang Van E`, ngày sinh 2000-0x-0x, đường dẫn `faces/person1.jpg`…) và **không có ảnh nào được đưa lên**. Hãy tự đặt ảnh vào thư mục `faces/`.

---

## 👥 Sinh viên thực hiện

| STT | Họ và tên | GitHub |
|:-:|---|---|
| 1 | Lại Đỗ Minh Quân | [@MinhQuan1411](https://github.com/MinhQuan1411) |
| 2 | Nguyễn Vũ Thanh | [@JustStarbon112](https://github.com/JustStarbon112) |
| 3 | Hồ Ấn Triệu | [@HoAnTrieu](https://github.com/HoAnTrieu) |
| 4 | Nguyễn Thị Thủy Tiên | [@ohgum998-max](https://github.com/ohgum998-max) |

## 1. Thiết kế CSDL

```mermaid
erDiagram
    Operator ||--o{ OperatorImages : "có nhiều ảnh (v2)"
    Operator |o--o{ FaceLog : "được nhận diện"
    Operator {
        INT op_id PK
        VARCHAR name "NOT NULL"
        DATE birth_date
        VARCHAR hometown
        VARCHAR job
        VARCHAR address
        VARCHAR image_path "v1"
        INT score "v3"
        INT plays "v3"
    }
    OperatorImages {
        INT img_id PK
        INT op_id FK "ON DELETE CASCADE"
        VARCHAR image_path "NOT NULL"
    }
    FaceLog {
        INT log_id PK
        INT op_id FK "ON DELETE SET NULL"
        DATETIME detected_time "NOT NULL"
        FLOAT confidence
    }
    HistoricalFigures {
        INT hf_id PK
        VARCHAR name
        VARCHAR image_path
    }
```

- `OperatorImages` có từ **phiên bản 2**; `HistoricalFigures` là bảng độc lập của **phiên bản 3** (cùng các cột `score`, `plays` của Operator).

| Script | CSDL | Thay đổi so với bản trước |
|---|---|---|
| `sql/01_LuuTruNhanDangKhuonMat.sql` | `FACE_RECOGNITION` | Bảng `Operator` có cột `image_path` (1 người 1 ảnh) và `FaceLog`. Dùng `CREATE DATABASE IF NOT EXISTS` và xoá bảng cũ trước khi tạo |
| `sql/02_LuuTruFace_GiaiDo.sql` | `FACE_RECOGNITION1` | Tách ảnh sang `OperatorImages` (1–n, xoá người thì xoá ảnh theo). `Operator` thêm `score`, `plays` |
| `sql/03_100NhanVatLichSu.sql` | `FACE_RECOGNITION1` | Bản 2 + bảng `HistoricalFigures` với 98 dòng tên và URL ảnh Wikimedia |

**Ý nghĩa các ràng buộc:**
- `FaceLog.op_id … ON DELETE SET NULL`: khi xoá một người, **nhật ký nhận diện vẫn được giữ** (để thống kê và truy vết) nhưng không còn trỏ tới người đó.
- `OperatorImages … ON DELETE CASCADE`: ảnh không còn chủ thì bị xoá theo.
- `confidence` lưu độ tin cậy của mô hình nhận diện ở từng lần ghi log.

## 2. Cách dùng

```bash
mysql -u root -p < sql/01_LuuTruNhanDangKhuonMat.sql      # hoặc mở bằng MySQL Workbench / phpMyAdmin rồi Execute
mysql -u root -p < sql/03_100NhanVatLichSu.sql            # chú ý: script 02/03 chạy DROP DATABASE FACE_RECOGNITION1
```
Một vài truy vấn mẫu cho ứng dụng nhận diện:
```sql
-- Ghi log khi camera nhận ra người có op_id = 1
INSERT INTO FaceLog (op_id, detected_time, confidence) VALUES (1, NOW(), 0.93);
-- Ai xuất hiện nhiều nhất hôm nay
SELECT o.name, COUNT(*) AS so_lan, AVG(f.confidence) AS tb_tin_cay
FROM FaceLog f JOIN Operator o ON o.op_id = f.op_id
WHERE DATE(f.detected_time) = CURDATE() GROUP BY o.op_id ORDER BY so_lan DESC;
-- Lấy toàn bộ ảnh mẫu để nạp vào bộ mã hoá khuôn mặt (face encoding)
SELECT o.op_id, o.name, i.image_path FROM Operator o JOIN OperatorImages i ON i.op_id = o.op_id;
```

## 3. Ưu điểm
- Thiết kế chuẩn hoá hợp lý: tách **người / ảnh / nhật ký**, dùng khoá ngoại với hành vi xoá phù hợp từng loại dữ liệu (CASCADE cho ảnh, SET NULL cho log).
- Bản 2 hỗ trợ **nhiều ảnh mỗi người**, giúp nhận diện chính xác hơn (lưu nhiều góc mặt, nhiều điều kiện ánh sáng).
- Có `confidence` và `detected_time` trong log, đủ để thống kê và chấm công.
- Script tự tạo CSDL, có thể chạy lại nhiều lần. Có dữ liệu mẫu để thử ngay.

## 4. Nhược điểm / hạn chế
1. **Repo chỉ có phần CSDL**. Chương trình nhận diện (Python/OpenCV) đọc và ghi các bảng này không nằm trong thư mục gốc.
2. **96/98 URL ảnh Wikimedia trong bảng `HistoricalFigures` sai đường dẫn**. Đường dẫn Wikimedia có dạng `/<a>/<ab>/<tên file>`, trong đó `a`, `ab` là các ký tự đầu của MD5 tên file. Kiểm tra cho thấy 96 URL không khớp quy tắc này nên sẽ trả **404**. Bảng nói "100 nhân vật" nhưng thực tế có 98 dòng, trong đó **2 trùng lặp** (Abraham Lincoln, King George III), còn 96 nhân vật khác nhau.
3. `HistoricalFigures` **không liên kết** với bảng nào. Cũng chưa có bảng lưu kết quả "ai giống nhân vật nào", nên cột `score`/`plays` chưa có dữ liệu để cập nhật.
4. Lưu **đường dẫn tuyệt đối tới ảnh trên máy** (bản gốc dùng `C:/code.python/faces/...`), không dùng được trên máy khác. Chưa lưu **vector đặc trưng khuôn mặt** (embedding), nên mỗi lần khởi động phải mã hoá lại toàn bộ ảnh.
5. Script 02/03 có `DROP DATABASE IF EXISTS`, **chạy lại sẽ xoá sạch log**. Chưa có index trên `FaceLog(detected_time)` hay `FaceLog(op_id)` cho truy vấn thống kê. Chưa khai báo `utf8mb4` một cách tường minh.
6. Lưu thông tin cá nhân (ngày sinh, địa chỉ) kèm ảnh mặt mà không có cơ chế phân quyền hay mã hoá. Đây là dữ liệu sinh trắc học nhạy cảm.

> Bản gốc `100nhanvat.sql` có chuỗi thừa `algorithmsalgorithms` ở dòng đầu (lỗi dán), gây lỗi cú pháp SQL. Bản trong repo đã xoá chuỗi này. Ngoài ra chỉ thay dữ liệu cá nhân bằng dữ liệu mẫu, không đổi cấu trúc.

## 5. Hướng khắc phục & tối ưu
- Bổ sung chương trình Python (`face_recognition`/`dlib`, hoặc InsightFace/ArcFace) kết nối bằng `mysql-connector-python`, có truy vấn tham số hoá. Ghi `FaceLog` có **chống lặp** (ví dụ chỉ ghi lại cùng một người sau 30 giây).
- Thêm bảng `FaceEmbeddings(op_id, vector BLOB/JSON, model_version)` để không phải mã hoá lại ảnh. Lưu **đường dẫn tương đối** hoặc lưu ảnh trên object storage.
- Lấy URL ảnh nhân vật qua **Wikimedia API** (hoặc dùng dạng `Special:FilePath/<tên file>`), xoá dòng trùng, thêm `UNIQUE(name)`. Thêm bảng `GameResults(op_id, hf_id, similarity, played_at)`.
- Thay `DROP DATABASE` bằng migration (Flyway/Alembic). Thêm index, `ENGINE=InnoDB DEFAULT CHARSET=utf8mb4`.
- Bảo vệ dữ liệu: tài khoản MySQL riêng với quyền tối thiểu, mã hoá trường nhạy cảm, có chính sách xoá dữ liệu khi người dùng yêu cầu.

## 🔐 Lỗ hổng còn tồn tại & hướng khắc phục (dành cho người tải về sử dụng)

> Đánh giá tĩnh mã nguồn ngày 13/12/2026. Dự án phục vụ **học tập**, chưa được kiểm thử bảo mật để dùng trong môi trường thật. Nếu tải về sử dụng, hãy đọc bảng dưới và khắc phục các mục 🔴 trước khi triển khai.

| # | Lỗ hổng | Vị trí | Mức | Rủi ro | Cách khắc phục |
|:-:|---|---|:-:|---|---|
| 1 | Script xoá CSDL/bảng trước khi tạo | `sql/02_…`, `sql/03_…` (`DROP DATABASE IF EXISTS FACE_RECOGNITION1`), `sql/01_…` (`DROP TABLE`) | 🔴 Cao | Chạy nhầm trên máy đã có CSDL cùng tên sẽ **mất toàn bộ dữ liệu** cũ | Đọc kỹ script, sao lưu (`mysqldump`) trước khi chạy; đổi tên CSDL nếu trùng |
| 2 | Lưu thông tin cá nhân không mã hoá, không phân quyền | bảng `Operator` (ngày sinh, quê quán, địa chỉ, ảnh) | 🟠 Trung bình | Ai có tài khoản MySQL là đọc được toàn bộ thông tin cá nhân và đường dẫn ảnh khuôn mặt | Tạo user MySQL riêng chỉ có quyền cần thiết (`GRANT SELECT, INSERT …`), không dùng `root`; mã hoá cột nhạy cảm; chỉ lưu dữ liệu cần thiết |
| 3 | Ảnh khuôn mặt là dữ liệu sinh trắc học | `faces/` (`image_path`) | 🟠 Trung bình | Dùng ảnh người thật khi chưa được đồng ý là vi phạm quyền riêng tư | Chỉ dùng ảnh có sự đồng ý; không commit ảnh lên Git (repo đã chặn sẵn) |
| 4 | Đường dẫn ảnh Wikimedia trong dữ liệu mẫu bị sai | `sql/03_100NhanVatLichSu.sql` | 🟡 Thấp | Tải ảnh thất bại hoặc tải nhầm ảnh khác | Kiểm tra lại URL trước khi tải; ưu tiên lưu ảnh cục bộ có kiểm soát |

### ✅ Checklist trước khi chạy

- [ ] Sao lưu MySQL trước khi chạy các script có `DROP`.
- [ ] Dùng user MySQL riêng, không dùng `root` mật khẩu rỗng.

---
*Bài tập Cơ sở dữ liệu / Nhận diện khuôn mặt · MySQL 8.*
