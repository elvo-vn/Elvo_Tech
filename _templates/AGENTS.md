# AGENTS.md — Quy tắc vận hành dự án (ELVO-TECH)

## 1. Hồ sơ dự án (Bắt buộc giữ nguyên cấu hình)
- **STACK_PROFILE:** `{{STACK_PROFILE}}`
- **PROJECT_TYPE:** `{{PROJECT_TYPE}}`
- **ACTIVE_PACKS:** `{{ACTIVE_PACKS}}`
- **MCP_PRESET:** `{{MCP_PRESET}}`

## 2. Quy chuẩn chung cho mọi AI Agent
- **Ngôn ngữ giao tiếp & bàn giao:** Tiếng Việt rõ ràng, giữ nguyên thuật ngữ kỹ thuật tiếng Anh (`RLS`, `RBAC`, `IDOR`, `SSR`, `LCP`, `Server Actions`).
- **Chuỗi phán quyết chuẩn:** Luôn dùng không dấu `CHOT` / `CAN SUA` / `CHAN` trong dòng đầu của `.bangiao/danh-gia.md`.
- **Dây chuyền 4 Agent nối ca (`/ship-*`):**
  1. `planner` → đọc `AGENTS.md`, `DESIGN.md` (nếu có UI), code hiện có → xuất `.bangiao/ke-hoach.md`.
  2. `coder` → chỉ thi công đúng `.bangiao/ke-hoach.md`, không tự ý sửa ngoài phạm vi → xuất `.bangiao/thay-doi.md`.
  3. `tester` → viết & chạy test hành vi, lint, typecheck, `knip`/`vulture`, kiểm UI bằng MCP → xuất `.bangiao/ket-qua-test.md`.
  4. `reviewer` → chỉ đọc (`git diff`, `git status`, `.bangiao/*`) → xuất `.bangiao/danh-gia.md`.
- **An toàn Git:** Tuyệt đối không chạy lệnh phá hủy hoặc tự ý `git merge`, `git push`, tạo PR trên `main`/`master`.

## 3. Áp dụng theo `PROJECT_TYPE`
- **`website`** (Website / Landing Page): Ưu tiên SSR/SSG, metadata OpenGraph, JSON-LD Schema, Core Web Vitals (LCP/CLS), semantic HTML, Light-first editorial/brand aesthetic.
- **`saas`** (Web App SaaS): Tập trung Auth, billing/webhook signature, multi-tenant isolation (`RLS`), rate-limit, Sentry observability, onboarding & empty states.
- **`management`** (Hệ thống quản lý ERP/CRM/POS): Tập trung **TanStack Table** (sort/filter/pagination/bulk actions), **Recharts** (biểu đồ vận hành), RBAC chặt theo vai trò, Soft Delete (`deleted_at`), `audit_logs`, phím tắt & mật độ thông tin rõ ràng.
