# ELVO-TECH — Kho Tài Nguyên AI Agent Đa Stack (Google Antigravity IDE)

Kho tài nguyên chuẩn hóa quy trình phát triển phần mềm đa stack cho **Google Antigravity IDE** trên Windows, tối ưu cho 3 loại hình dự án: **Website / Landing Page (`website`)**, **Web App SaaS (`saas`)**, và **Hệ thống quản lý ERP/CRM/POS (`management`)**.

---

## 1. Kiến trúc 5 Gói (`A` → `E`)

Mỗi gói áp dụng mô hình **Dây chuyền 4 Agent nối ca** (`planner → coder → tester → reviewer`) qua sổ bàn giao `.bangiao/` và lệnh `/ship-*`, tuyệt đối không tự `git merge` hay `git push`:

| Gói | Lệnh gọi nhanh | Vai trò chính |
|---|---|---|
| **`A-uxui`** | `/ship-uxui` | `DESIGN.md` (light-first, WCAG), `shadcn MCP` + `21st` + `Motion Primitives`, **TanStack Table + Recharts** (`management`), **SEO/JSON-LD** (`website`), test giao diện qua `Playwright` / `Chrome DevTools` |
| **`B-backend`** | `/ship-backend` | API / Server Actions / PHP / Python, validate `Zod`/`Pydantic`, tra cứu `Context7`, phân tích caller/AST bằng `Serena`, `Vitest`/`pytest`, dọn dead code với `Knip`/`Vulture` |
| **`C-database`** | `/ship-database` | `Supabase MCP`, SQL migration an toàn kèm rollback, 100% `public` tables bật **RLS + RBAC multi-tenant**, Soft Delete (`deleted_at`), `audit_logs` |
| **`D-security`** | `/ship-security` | Chống IDOR/XSS/SQLi, verify chữ ký Webhook, rate-limit, bảo vệ `.env`, kiểm toán `Gitleaks` + `npm audit`/Semgrep, và `Promptfoo` Red Teaming (nếu có AI) |
| **`E-deploy`** | `/ship-deploy` | GitHub Actions CI (`quality-gate.yml`), `GitHub MCP`, quy trình deploy Vercel/VPS/WordPress, `Sentry` observability, runbook rollback, tùy chọn đóng gói desktop `Pake` |

### Các Stack được hỗ trợ (`_templates/stacks/`)
- `nextjs-supabase` — Next.js App Router + TypeScript + Tailwind/shadcn + Supabase
- `static-html` — HTML5 semantic + CSS/Tailwind + Vanilla JS
- `wordpress-php` — WordPress Block/Classic Theme, Plugin, Nonce & `$wpdb->prepare`
- `python-api` — FastAPI / Python `>=3.11` + `uv` + Pydantic v2 + Pytest

---

## 2. Cài đặt MCP cho Google Antigravity IDE (Windows)

Để Antigravity chạy nhanh và không quá tải context:
- **3 MCP Lõi (`_templates/mcp/mcp_core.json`)** — cài toàn máy tại `C:\Users\<USERNAME>\.gemini\config\mcp_config.json`:
  - `context7` (`npx -y @upstash/context7-mcp@latest`)
  - `serena` (`uvx -p 3.13 --from git+https://github.com/oraios/serena serena start-mcp-server --context=antigravity`)
  - `playwright` (`npx -y @playwright/mcp@latest`)
- **6 MCP Tùy chọn (`_templates/mcp/mcp_optional.json`)** — tự động gộp vào dự án qua `-McpPreset`:
  - `shadcn`, `21st`, `figma`, `chrome-devtools`, `supabase`, `github`

Xem chi tiết cách lấy token (`TWENTYFIRST_TOKEN`, `GITHUB_PERSONAL_ACCESS_TOKEN`, v.v.) và thiết lập biến môi trường Windows trong [`_templates/mcp/MCP-SETUP.md`](_templates/mcp/MCP-SETUP.md) và [`_templates/.env.mcp.example`](_templates/.env.mcp.example).

---

## 3. Hướng dẫn sử dụng (`install.ps1` & `bootstrap.ps1`)

### Cách 1: Cài trực tiếp từ repo `ELVO-TECH` đã clone trên máy (`_scripts/install.ps1`)

#### 1) Landing Page tĩnh (`static-html` + `website`)
```powershell
.\_scripts\install.ps1 -Target "D:\Projects\my-landing" -Packs A,E -Stack static-html -ProjectType website -McpPreset frontend
```

#### 2) Website WordPress (`wordpress-php` + `website`)
```powershell
.\_scripts\install.ps1 -Target "D:\Projects\wp-company" -Packs A,B,D,E -Stack wordpress-php -ProjectType website -McpPreset frontend
```

#### 3) Web App SaaS Next.js + Supabase (`nextjs-supabase` + `saas`)
```powershell
.\_scripts\install.ps1 -Target "D:\Projects\my-saas" -Packs A,B,C,D,E -Stack nextjs-supabase -ProjectType saas -McpPreset fullstack
```

#### 4) Hệ thống quản lý ERP / CRM / POS (`nextjs-supabase` + `management`)
```powershell
.\_scripts\install.ps1 -Target "D:\Projects\elvo-erp" -Packs A,B,C,D,E -Stack nextjs-supabase -ProjectType management -McpPreset fullstack
```

### Cách 2: Bootstrap từ xa sau khi đẩy `ELVO-TECH` lên GitHub (`_scripts/bootstrap.ps1`)
Chạy trực tiếp trong thư mục dự án mới — script sẽ tự clone tạm, cài vào `-Target`, rồi dọn sạch thư mục tạm:

```powershell
# Ví dụ 1: Landing Page tĩnh
.\bootstrap.ps1 -RepoUrl "https://github.com/<org>/ELVO-TECH.git" -Target "." -Packs A,E -Stack static-html -ProjectType website -McpPreset frontend

# Ví dụ 2: Website WordPress
.\bootstrap.ps1 -RepoUrl "https://github.com/<org>/ELVO-TECH.git" -Target "." -Packs A,B,D,E -Stack wordpress-php -ProjectType website -McpPreset frontend

# Ví dụ 3: Web App SaaS Next.js + Supabase
.\bootstrap.ps1 -RepoUrl "https://github.com/<org>/ELVO-TECH.git" -Target "." -Packs A,B,C,D,E -Stack nextjs-supabase -ProjectType saas -McpPreset fullstack

# Ví dụ 4: Hệ thống ERP / POS
.\bootstrap.ps1 -RepoUrl "https://github.com/<org>/ELVO-TECH.git" -Target "." -Packs A,B,C,D,E -Stack nextjs-supabase -ProjectType management -McpPreset fullstack
```

---

## 4. Vận hành trong dự án sau khi cài đặt

1. Mở thư mục dự án đích trong **Google Antigravity IDE**.
2. Kiểm tra file `AGENTS.md` ở gốc dự án (`STACK_PROFILE`, `PROJECT_TYPE`).
3. Khởi tạo nhánh tính năng (`git checkout -b feat/ten-tinh-nang`) — **không chạy `/ship-*` trên `main`/`master`**.
4. Gọi dây chuyền tương ứng: `/ship-uxui`, `/ship-backend`, `/ship-database`, `/ship-security`, `/ship-deploy`.
5. Đọc kết quả phán quyết ở `.bangiao/danh-gia.md` (`PHAN QUYET: CHOT / CAN SUA / CHAN`) trước khi tự commit & tạo PR.
