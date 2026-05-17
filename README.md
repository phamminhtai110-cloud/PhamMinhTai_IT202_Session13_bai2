# PhamMinhTai_IT202_Session13_bai2

# [Vận dụng cơ bản 2] - Kiểm soát trạng thái lịch khám

## 1. Mô tả vấn đề

Hệ thống phòng khám quy định:

- Khi lịch khám đã có trạng thái `Completed`
- Dữ liệu được xem là đã đóng sổ
- Không được phép thay đổi lại trạng thái

Lập trình viên cũ đã viết Trigger để bảo vệ quy tắc này nhưng lại dùng sai logic giữa `OLD` và `NEW`, khiến cả những cập nhật hợp lệ cũng bị chặn.

---

# 2. Phân tích lỗi

## Câu lệnh kiểm thử

```sql id="a7d1vk"
UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;
