# Quy chuẩn Audit Log & Soft Delete (C-database)

- **Soft Delete (`deleted_at`):**
  - Các bảng nghiệp vụ cốt lõi (`users`, `organizations`, `customers`, `orders`, `invoices`, `products`, `contracts`) dùng cột `deleted_at timestamptz NULL` thay vì `DELETE` cứng làm mất dấu vết kế toán/vận hành.
  - Mọi `SELECT` nghiệp vụ và RLS policy đọc thường phải lọc `deleted_at IS NULL` (hoặc tạo partial index `WHERE deleted_at IS NULL`).
  - Tạo unique constraint dạng partial unique index (`CREATE UNIQUE INDEX ... WHERE deleted_at IS NULL`) để cho phép tạo lại bản ghi sau khi xóa mềm.
- **Bảng `audit_logs` bắt buộc cho `saas` & `management`:**
  - Ghi lại mọi thao tác nhạy cảm (đổi quyền RBAC, sửa giá/chiết khấu, duyệt/hủy đơn, xóa mềm, xuất dữ liệu):
    `id`, `org_id`, `actor_id`, `action`, `entity_type`, `entity_id`, `old_data jsonb`, `new_data jsonb`, `ip_address`, `created_at`.
  - Bảng `audit_logs` chỉ cho phép `INSERT` (append-only), cấm `UPDATE`/`DELETE` từ user thường qua RLS.
