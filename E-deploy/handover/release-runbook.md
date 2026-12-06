# Release Runbook (`.bangiao/release-runbook.md`)

## 1. Kiểm tra trước khi Deploy (Pre-flight)
- [ ] Nhánh PR đã pass toàn bộ job trong `.github/workflows/quality-gate.yml`
- [ ] Đã kiểm tra đủ biến môi trường Production (Supabase, Sentry, Webhook secret...)
- [ ] Đã backup DB (nếu có migration thay đổi dữ liệu)

## 2. Thứ tự triển khai (Deployment Steps)
1. Áp dụng Database Migration (nếu có thay đổi từ `C-database`).
2. Merge PR vào nhánh phát hành / kích hoạt deploy trên Vercel hoặc VPS.
3. Kiểm tra endpoint `/api/health` và mở URL production bằng trình duyệt.
4. Theo dõi dashboard **Sentry** trong 15 phút đầu.

## 3. Phương án Rollback khẩn cấp
- **Code / Frontend / API (Vercel):** Chọn deployment ổn định gần nhất → **Instant Rollback**.
- **Code trên VPS:** `git checkout <tag-truoc>` và khởi động lại service/container.
- **Database:** Chạy khối `-- ROLLBACK` đã chuẩn bị trong file migration tương ứng (nếu an toàn dữ liệu).
