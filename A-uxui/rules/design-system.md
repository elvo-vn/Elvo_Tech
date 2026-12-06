# Quy chuẩn Design System & Giao diện (A-uxui)

- **Nguồn chân lý `DESIGN.md`:** Trước khi tạo hoặc sửa UI, đọc `DESIGN.md` ở gốc dự án. Mọi màu sắc, typography, spacing, border-radius phải map về token trong `DESIGN.md`. Sau khi sửa `DESIGN.md`, bắt buộc kiểm tra trên Windows bằng:
  `npx -p @google/design.md designmd lint DESIGN.md`
- **Light-first, chống AI-slop:**
  - Mặc định ưu tiên nền sáng sạch, độ tương phản chữ/nền đạt tối thiểu WCAG AA (`4.5:1` cho văn bản thường, `3:1` cho tiêu đề lớn/icon).
  - Cấm lạm dụng gradient tím-xanh sáo rỗng, bóng đổ phát sáng neon, card đồng dạng vô hồn, hoặc nhồi glassmorphism tối mờ làm giảm khả năng đọc.
- **Tái sử dụng Primitive & Motion có kiểm soát:**
  - Dùng component `shadcn/ui` (qua `shadcn` MCP) và `21st` trước khi tự viết từ đầu.
  - Micro-interaction lấy từ `Motion Primitives` hoặc CSS GPU (`transform`, `opacity`), thời lượng ngắn (`150ms`–`240ms`), bắt buộc tôn trọng `prefers-reduced-motion: reduce`.
  - Mọi nút bấm/link phải có hành động thật (`Zero Dead Buttons`), đầy đủ trạng thái `hover`, `focus-visible`, `disabled`, `loading`, `empty`, `error`.
