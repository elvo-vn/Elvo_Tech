# Stack Profile: Next.js + Supabase (`nextjs-supabase`)

## Kiến trúc chuẩn
- **Frontend/SSR:** Next.js App Router (Server Components mặc định, `'use client'` chỉ ở component tương tác), TypeScript strict, Tailwind CSS + `shadcn/ui`.
- **UI Data & Motion:** `TanStack Table` cho bảng ERP/CRM/POS, `Recharts` cho biểu đồ, `motion` / `Motion Primitives` cho micro-interactions.
- **Backend & Auth:** Route Handlers (`/api/*`) + Server Actions có validate đầu vào bằng `zod`, Supabase Auth (`@supabase/ssr`), phân tách rõ `anon` client và `service_role` (chỉ dùng phía server khi thật sự cần).
- **Database:** PostgreSQL qua Supabase, bắt buộc RLS + RBAC multi-tenant (`org_id`/`tenant_id`), Soft Delete (`deleted_at`), `audit_logs`.

## Lệnh kiểm thử & chất lượng bắt buộc
- Lint & Typecheck: `npm run lint` và `npx tsc --noEmit`
- Unit / Integration test: `npx vitest run` (hoặc `npm test`)
- Quét code dư: `npx knip`
- Kiểm tra Design System (nếu có `DESIGN.md`): `npx -p @google/design.md designmd lint DESIGN.md`
- Quét bảo mật: `npm audit --audit-level=high` và `gitleaks detect --no-git` (nếu cài)
