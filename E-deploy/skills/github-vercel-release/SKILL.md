---
name: github-vercel-release
description: >-
  Quy trình phát hành an toàn cho Next.js/Vercel, Static HTML, VPS (Python API) và WordPress:
  CI Quality Gate, dùng GitHub MCP, kiểm tra biến môi trường và rollback.
---

# Quy trình Release với GitHub, Vercel & VPS/WordPress

## 1. GitHub Quality Gate & GitHub MCP
- Cài `_templates/ci/quality-gate.yml` vào `.github/workflows/quality-gate.yml` của dự án.
- Nếu bật `github` MCP (`https://api.githubcopilot.com/mcp/`): dùng để kiểm tra trạng thái Workflow runs, PR checks hoặc đọc release tags; **không tự merge PR hay push thẳng `main`/`master`**.

## 2. Quy trình theo Hạ tầng Deploy
- **Vercel (`nextjs-supabase` / `static-html`):**
  1. Kiểm tra đủ Production Environment Variables (đối chiếu `.env.example`), phân biệt `Preview` vs `Production`.
  2. Chạy `npm run build` ở local hoặc Deploy Preview URL trước khi promote Production.
  3. Kiểm tra `/api/health` (status `200`) và các trang trọng yếu bằng `Playwright MCP`.
  4. Rollback khi có sự cố: dùng Vercel Instant Rollback về deployment trước đó.
- **VPS / Container (`python-api`):**
  1. Chạy `alembic upgrade head` (nếu có migration) trước hoặc trong pre-deploy hook sau khi đã backup DB.
  2. Dùng systemd/Docker healthcheck (`/health`) và giữ tag image cũ để rollback `docker compose`.
- **WordPress / PHP (`wordpress-php`):**
  1. Backup database & thư mục `wp-content/themes` / `plugins` trước khi upload.
  2. Kiểm tra `php -l`, bật maintenance ngắn nếu cần, purge cache CDN/plugin và kiểm tra form/SEO sau deploy.
