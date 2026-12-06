---
version: alpha
name: ELVO Light Editorial & Precision UI
description: >-
  Light-first, high-contrast design system built for clarity, fast scanning,
  and authentic product craft without generic AI gradients or visual clutter.
colors:
  background: "#FAFAF9"
  surface: "#FFFFFF"
  surface-subtle: "#F4F4F5"
  surface-elevated: "#FFFFFF"
  primary: "#18181B"
  on-primary: "#FFFFFF"
  secondary: "#52525B"
  on-secondary: "#FFFFFF"
  accent: "#0F766E"
  on-accent: "#FFFFFF"
  accent-subtle: "#CCFBF1"
  border: "#E4E4E7"
  border-strong: "#D4D4D8"
  danger: "#B91C1C"
  on-danger: "#FFFFFF"
  warning: "#B45309"
  success: "#15803D"
typography:
  display-lg:
    fontFamily: Plus Jakarta Sans
    fontSize: 48px
    fontWeight: 700
    lineHeight: 1.1
    letterSpacing: -0.03em
  h1:
    fontFamily: Plus Jakarta Sans
    fontSize: 32px
    fontWeight: 700
    lineHeight: 1.2
    letterSpacing: -0.02em
  h2:
    fontFamily: Plus Jakarta Sans
    fontSize: 24px
    fontWeight: 600
    lineHeight: 1.25
    letterSpacing: -0.015em
  body-md:
    fontFamily: Inter
    fontSize: 15px
    fontWeight: 400
    lineHeight: 1.6
    letterSpacing: 0em
  label-sm:
    fontFamily: Inter
    fontSize: 12px
    fontWeight: 600
    lineHeight: 1.4
    letterSpacing: 0.02em
  mono-sm:
    fontFamily: JetBrains Mono
    fontSize: 13px
    fontWeight: 500
    lineHeight: 1.5
    letterSpacing: 0em
rounded:
  xs: 4px
  sm: 6px
  md: 8px
  lg: 12px
  full: 9999px
spacing:
  xs: 4px
  sm: 8px
  md: 16px
  lg: 24px
  xl: 32px
  2xl: 48px
motion:
  feedback:
    duration: 150ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
  panel:
    duration: 240ms
    delay: 0ms
    timingFunction: cubic-bezier(0.2, 0, 0, 1)
components:
  button-primary:
    backgroundColor: "{colors.accent}"
    textColor: "{colors.on-accent}"
    typography: "{typography.label-sm}"
    rounded: "{rounded.md}"
    height: 40px
    padding: 16px
  button-secondary:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.primary}"
    typography: "{typography.label-sm}"
    rounded: "{rounded.md}"
    height: 40px
    padding: 16px
  card-surface:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.primary}"
    rounded: "{rounded.lg}"
    padding: 20px
  input-field:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.primary}"
    typography: "{typography.body-md}"
    rounded: "{rounded.md}"
    height: 40px
    padding: 12px
---

## Overview

Hệ thống thiết kế ưu tiên **Light-first**, độ tương phản cao, phân cấp thị giác rõ ràng theo tinh thần báo chí hiện đại kết hợp phần mềm vận hành chính xác (precision software). Phù hợp cả Website/Landing Page lẫn SaaS và hệ thống quản lý ERP/CRM/POS.

## Colors

Bảng màu tiết chế, lấy nền đá sáng ấm (`{colors.background}`) và bề mặt trắng sạch (`{colors.surface}`) làm chủ đạo, chỉ dùng duy nhất một màu nhấn Deep Teal (`{colors.accent}`) cho hành động chính và điểm neo điều hướng.

- **Nền & Bề mặt:** `{colors.background}` (`#FAFAF9`) cho canvas trang, `{colors.surface}` (`#FFFFFF`) cho card, bảng dữ liệu và modal.
- **Chữ chính & Phụ:** `{colors.primary}` (`#18181B`) đạt tương phản cao; `{colors.secondary}` (`#52525B`) cho mô tả, metadata và nhãn cột bảng.
- **Điểm nhấn:** `{colors.accent}` (`#0F766E`) — không lạm dụng trên chữ trang trí hay viền thừa.

## Typography

Phối hợp **Plus Jakarta Sans** cho tiêu đề có cá tính rõ ràng, **Inter** cho nội dung và bảng dữ liệu mật độ cao, cùng **JetBrains Mono** (`tabular-nums`) cho mã đơn hàng, giá tiền, ID và số liệu KPI.

## Layout

Tuân thủ lưới `8px` và container tối đa `1280px` cho Website/SaaS hoặc fluid full-width (`padding: 24px`) cho Workspace quản trị ERP/CRM/POS. Khoảng trắng có chủ đích, tránh nhồi nhét card đồng dạng.

## Elevation & Depth

Phân tầng bằng đường viền sắc nét `1px solid {colors.border}` thay cho đổ bóng nặng. Chỉ các lớp nổi (Dropdown, Dialog, Popover) dùng bóng nhẹ `0 10px 30px -10px rgba(24, 24, 27, 0.08)`.

## Shapes

Bo góc gọn gàng (`{rounded.md}` = `8px` cho nút/input, `{rounded.lg}` = `12px` cho card/bảng), đồng bộ từ component nhỏ đến container lớn.

## Motion & Micro-interaction

Chuyển động nhanh, dứt khoát (`150ms` cho hover/focus, `240ms` cho drawer/dialog) bằng `Motion Primitives` hoặc CSS GPU (`transform`, `opacity`). Bắt buộc hỗ trợ `prefers-reduced-motion: reduce`.

## Voice & Content Strategy

Ngôn từ súc tích, trực diện theo ngữ cảnh tiếng Việt thực tế. Không dùng copy sáo rỗng; mọi empty state đều có hướng dẫn hành động cụ thể.

## Components

- Dùng primitive từ `shadcn/ui` làm nền tảng Accessibility (ARIA, keyboard nav, focus ring).
- Bảng dữ liệu quản trị dùng **TanStack Table**; biểu đồ dùng **Recharts**; hiệu ứng micro-interaction tiết chế từ **Motion Primitives** / **21st.dev**.

## Do's and Don'ts

- **Do:** Giữ nền sáng sạch mặc định, dùng `tabular-nums` cho mọi cột số liệu, kiểm tra WCAG AA bằng `npx -p @google/design.md designmd lint DESIGN.md`.
- **Don't:** Tuyệt đối tránh gradient tím-xanh sáo rỗng, glassmorphism tối mờ mù chữ, card glow phát sáng tràn lan, hoặc chữ xám nhạt khó đọc trên nền trắng.
