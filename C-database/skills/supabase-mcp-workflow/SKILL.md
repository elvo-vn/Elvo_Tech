---
name: supabase-mcp-workflow
description: >-
  Quy trình làm việc an toàn với Supabase MCP (https://mcp.supabase.com/mcp):
  kiểm tra schema, áp dụng migration, sinh TypeScript types và rà soát RLS advisors.
---

# Quy trình Supabase MCP (`https://mcp.supabase.com/mcp`)

## 1. Nguyên tắc kết nối an toàn
- Luôn kiểm tra đúng `project_id` / environment (dev/staging trước khi đụng production).
- Với dự án có dữ liệu nhạy cảm hoặc chỉ cần kiểm tra, ưu tiên cấu hình `?project_ref=<ref>&read_only=true&features=database,docs` khi chỉ đọc.
- Nếu chạy local Supabase CLI: endpoint MCP mặc định là `http://localhost:54321/mcp`.

## 2. Quy trình chuẩn
1. **Khảo sát (`list_tables`, `list_migrations`):** Kiểm tra bảng, cột và migration đã chạy trước khi thiết kế bảng mới.
2. **Thiết kế & Tạo file migration cục bộ:** Lưu SQL vào `supabase/migrations/` để git quản lý lịch sử (không chạy SQL tay trôi nổi trên production mà không có file migration).
3. **Áp dụng & Kiểm chứng (`apply_migration`, `execute_sql`):**
   - Kiểm tra mọi bảng trong `public` đều có `relrowsecurity = true`:
     ```sql
     SELECT tablename, rowsecurity
     FROM pg_tables
     WHERE schemaname = 'public';
     ```
4. **Rà Advisors (`get_advisors`):** Chạy cả security advisor (tìm bảng thiếu RLS / hàm thiếu `search_path`) và performance advisor (tìm missing FK index).
5. **Sinh Types:** Cập nhật lại TypeScript types (`generate_typescript_types` hoặc `supabase gen types typescript`).
