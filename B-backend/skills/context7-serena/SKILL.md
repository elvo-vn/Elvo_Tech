---
name: context7-serena
description: >-
  Sử dụng Context7 MCP để tra tài liệu phiên bản mới nhất và Serena MCP để
  phân tích symbol, caller và refactor chính xác cấp độ IDE/LSP.
---

# Quy trình dùng `context7` + `serena` MCP

## 1. Tra cứu API thật bằng `context7` (`@upstash/context7-mcp@latest`)
Trước khi viết code với bất kỳ thư viện/framework nào (`Next.js`, `Supabase`, `Zod`, `TanStack`, `FastAPI`, `Pydantic`):
1. Gọi `resolve-library-id` với `libraryName` và `query` mô tả tác vụ (ví dụ: `"Next.js 15 route handler cookies"`).
2. Gọi `query-docs` với `libraryId` chính xác vừa lấy (hoặc `/supabase/supabase`, `/vercel/next.js`) để đọc chữ ký hàm & ví dụ mới nhất.
3. Không dùng các API deprecated mà `context7` đã thay thế.

## 2. Phân tích AST & Caller bằng `serena` (`serena start-mcp-server --context=antigravity`)
1. Khi chạy từ global MCP config của Antigravity, đầu phiên hãy kích hoạt dự án: gọi công cụ activation với đường dẫn thư mục dự án hiện tại.
2. Dùng `find_symbol` / `get_symbols_overview` đọc khung file trước thay vì đọc toàn bộ file dài.
3. Trước khi sửa chữ ký hàm, schema hoặc xóa code: bắt buộc gọi `find_referencing_symbols` để liệt kê 100% điểm gọi (callers) và cập nhật đồng bộ.
4. Với refactor hàng loạt hoặc đổi tên symbol: ưu tiên dùng `rename_symbol` / `replace_symbol_body` thay vì find-and-replace mù.
