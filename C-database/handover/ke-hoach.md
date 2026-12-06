# Kế hoạch thi công Database (`.bangiao/ke-hoach.md`)

> *(Nếu chưa rõ quy tắc tenant, role hoặc retention dữ liệu, đặt `## CÂU HỎI CÒN BỎ NGỎ` ở đầu file).*

## 1. Thông tin chung
- **Nhiệm vụ:**
- **STACK_PROFILE / PROJECT_TYPE:**

## 2. Schema, Index & Soft Delete dự kiến
- **Bảng / Cột thêm mới hoặc chỉnh sửa:**
- **Foreign Keys & Indexes:**
- **Soft Delete (`deleted_at`) & `audit_logs`:**

## 3. Ma trận RLS & RBAC
- Bảng `public` nào cần bật RLS:
- Policy `SELECT` / `INSERT` / `UPDATE` / `DELETE` theo từng role:

## 4. Phương án Rollback & Rủi ro Migration
- **Lệnh Rollback (Down SQL):**
- **Rủi ro lock bảng / backfill:**
