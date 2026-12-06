---
name: shadcn-21st-motion
description: >-
  Hướng dẫn dùng shadcn MCP, 21st CLI/MCP, Motion Primitives, TanStack Table và Recharts
  để dựng UI sản phẩm nhanh, chuẩn accessibility và không tự viết lại bánh xe.
---

# Xây UI với shadcn, 21st.dev, Motion Primitives & Data Components

## 1. `shadcn` MCP (Nền tảng Primitive)
- Cấu hình chính thức: `npx -y shadcn@latest mcp` (đọc tự động `components.json` và custom registries).
- Luôn ưu tiên tìm và cài component từ `shadcn` trước khi tự code modal, popover, select, tabs, dialog.
- Lệnh cài component trực tiếp:
  `npx shadcn@latest add button dialog table`

## 2. `21st.dev` CLI & MCP (`@21st-dev/cli`)
- Tìm kiếm trước khi code:
  `npx @21st-dev/cli search "pricing table" --limit 10`
  `npx @21st-dev/cli search button --type c`
- Xem code hoặc cài trực tiếp vào `components/ui/`:
  `npx @21st-dev/cli get <id>`
  `npx @21st-dev/cli add <user>/<slug>` (hoặc `npx shadcn@latest add "https://21st.dev/r/<user>/<slug>"`)
- Nếu dùng `21st` MCP (`https://21st.dev/api/mcp`), kiểm tra `aiGenerationEnabled` trước khi gọi `generate`; nếu tài khoản không bật AI credits thì chỉ dùng `search` + `get_component` rồi tự tùy biến theo `DESIGN.md`.

## 3. Motion Primitives (`ibelick/motion-primitives`)
- Cài thư viện nền:
  `npm install motion lucide-react`
- Cài từng component hiệu ứng theo lệnh chính thức từ repo:
  `npx motion-primitives@latest add text-effect`
  hoặc qua shadcn registry:
  `npx shadcn@latest add "https://motion-primitives.com/c/text-effect.json"`
- Bắt buộc bọc hoặc cấu hình hỗ trợ `prefers-reduced-motion: reduce`.

## 4. Cho Hệ thống quản lý (`PROJECT_TYPE: management`)
- **Bảng dữ liệu:** dùng `@tanstack/react-table` kết hợp `shadcn` Table (sort, filter, pagination, row selection).
- **Biểu đồ:** dùng `recharts` với màu lấy từ CSS variables trong `DESIGN.md` và `tabular-nums` cho trục/tooltip.
