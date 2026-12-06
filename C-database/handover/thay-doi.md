# Tóm tắt thay đổi Database (`.bangiao/thay-doi.md`)

## 1. File Migration & Schema Types đã tạo/sửa
- `supabase/migrations/...sql`: mô tả bảng, index, RLS, trigger.
- File types / ORM schema:

## 2. Policy RLS & Rollback đã đính kèm
- Danh sách policy mới/sửa:
- Vị trí script Rollback:

## 3. Tự kiểm tra trước bàn giao
- [ ] 100% bảng `public` mới đều có `ENABLE ROW LEVEL SECURITY`
- [ ] Đã có index cho toàn bộ khóa ngoại và `org_id` / `deleted_at`
