# Kết quả kiểm thử Database (`.bangiao/ket-qua-test.md`)

## 1. Kiểm tra Migration & Rollback
- Áp dụng migration trên local/staging: *(PASS / FAIL)*
- Kiểm tra script rollback: *(PASS / FAIL)*

## 2. Kiểm tra 100% RLS & Cô lập Multi-Tenant
- Kiểm tra `pg_tables` (`rowsecurity = true` cho mọi bảng `public`): *(PASS / FAIL)*
- **Happy path** (user đúng `org_id`/role đọc & ghi thành công): *(PASS / FAIL)*
- **Edge case** (soft delete + unique index / không N+1 query): *(PASS / FAIL)*
- **Failure case** (cross-tenant IDOR giữa `org_A` và `org_B`, `anon` truy cập trái phép, sửa `audit_logs`): *(PASS — bị chặn)*

## 3. Supabase Security & Performance Advisors (nếu dùng Supabase)
- Kết quả `get_advisors`:

## 4. Kết luận QA
- **Trạng thái:** `PASS` / `FAIL`
