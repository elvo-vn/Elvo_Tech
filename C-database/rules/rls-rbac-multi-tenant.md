# Quy chuẩn RLS & RBAC Multi-Tenant (C-database)

- **100% Bảng `public` bật Row Level Security (RLS):**
  - Mọi bảng nằm trong schema `public` (đặc biệt trên Supabase/PostgreSQL) BẮT BUỘC phải `ALTER TABLE ... ENABLE ROW LEVEL SECURITY;`.
  - Nếu bảng mới tạo chưa có policy phù hợp, không mở quyền `anon`/`authenticated` mặc định (`deny-by-default`).
- **Cô lập Tenant & Kiểm soát theo Vai trò (RBAC):**
  - Với dự án `saas` và `management` (ERP/CRM/POS) multi-tenant: mọi bảng nghiệp vụ phải gắn `org_id` / `tenant_id` (`NOT NULL` + Foreign Key).
  - Policy đọc/ghi phải kiểm tra thành viên tổ chức và role (`owner`, `admin`, `staff`, `viewer`) qua hàm helper dùng `(SELECT auth.uid())` và index cột `org_id`/`user_id` để tránh quét tuần tự chậm.
- **Không lạm dụng `service_role`:**
  - `service_role` tuyệt đối không đưa xuống client. Chỉ dùng ở server/webhook đã xác thực chữ ký.
- **Index & Foreign Key:** Mọi khóa ngoại (`*_id`) và cột hay filter (`org_id`, `deleted_at`, `created_at`) phải có index tương ứng.
