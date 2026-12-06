---
name: ui-testing-mcp
description: >-
  Quy trình kiểm thử giao diện tự động bằng Playwright MCP và Chrome DevTools MCP:
  diệt dead buttons, kiểm tra console/network, responsive và Core Web Vitals (LCP/CLS).
---

# Kiểm thử UI tự động bằng MCP

## 1. Playwright MCP (`@playwright/mcp@latest`)
Dùng để kiểm tra luồng tương tác thật trên trình duyệt:
1. Mở URL ứng dụng (`http://localhost:3000` hoặc file tĩnh qua local server).
2. Chụp accessibility snapshot để liệt kê toàn bộ nút bấm (`button`), link (`a`), form và input.
3. Click kiểm tra các hành động mới/sửa — xác nhận không có **dead button** (nút bấm không phản hồi hoặc link `#`).
4. Test form validation: nhập dữ liệu hợp lệ (happy path) và dữ liệu lỗi/rỗng (failure case).
5. Kiểm tra ở 2 viewport chuẩn:
   - Desktop: `1440 x 900`
   - Mobile: `390 x 844`
   Xác nhận `document.documentElement.scrollWidth <= document.documentElement.clientWidth`.

## 2. Chrome DevTools MCP (`chrome-devtools-mcp@latest`)
Dùng khi cần soi sâu hiệu năng, network hoặc debug DOM/CSS:
- Kiểm tra `list_console_messages` (mục tiêu: `0` error, không hydration mismatch trên Next.js).
- Kiểm tra `list_network_requests` (không có asset `404` hoặc API `500`).
- Với trang `website`: chạy trace kiểm tra LCP (< `2.5s` ở môi trường chuẩn) và CLS (< `0.1`).

## 3. Figma MCP (`https://mcp.figma.com/mcp`, nếu dự án có link Figma)
- Thứ tự chuẩn từ hướng dẫn Figma: `get_design_context` → `get_metadata` (nếu frame lớn) → `get_screenshot` → `get_variable_defs` → đối chiếu 1:1 với `DESIGN.md`.
