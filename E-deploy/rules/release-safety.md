# Quy chuẩn An toàn Phát hành & Deploy (E-deploy)

- **Chặn đẩy thẳng lên `main`/`master`:** Mọi thay đổi cấu hình CI/CD, Docker, Vercel, hoặc release script phải đi qua nhánh tính năng và PR được review.
- **Không tự ý Merge / Push / Release:** AI Agent chuẩn bị đầy đủ cấu hình, chạy smoke check, viết `release-runbook.md` & `client-handover.md`, nhưng **tuyệt đối không tự ý chạy `git merge`, `git push --force`, hay bấm deploy production khi chưa có lệnh xác nhận của người dùng**.
- **Checklist Bắt buộc trước khi Phát hành:**
  1. CI Quality Gate (`_templates/ci/quality-gate.yml`) xanh 100%: secret scan, lint, typecheck, test, `knip`/`vulture`.
  2. Đủ biến môi trường Production (chỉ kiểm tra tên biến trên platform, không in giá trị secret ra log).
  3. Có kế hoạch **Rollback** rõ ràng (Vercel Instant Rollback, Git tag/release trước đó, hoặc backup DB/WordPress trước nâng cấp).
  4. Cấu hình giám sát lỗi (`Sentry`) và kiểm tra `/api/health` + các luồng cốt lõi sau khi lên bản mới.
