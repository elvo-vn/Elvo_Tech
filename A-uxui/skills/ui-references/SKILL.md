---
name: ui-references
description: >-
  Kho nguồn tham khảo thiết kế & asset thị giác chất lượng cao (không AI-slop)
  kèm hướng dẫn dùng Playwright MCP chụp layout tham chiếu khi lên ý tưởng UI.
---

# Nguồn tham khảo UI/UX & Cách trích xuất layout mẫu

## 1. Danh sách Gallery tham khảo chuẩn mực
Khi `planner` cần định hướng bố cục hoặc tìm cảm hứng thực tế (tránh bịa layout AI rập khuôn), tham khảo đúng nhóm nguồn sau:

| Nhóm | Nguồn | Mục đích sử dụng |
|---|---|---|
| Layout Website tối giản | `https://minimal.gallery` | Bố cục editorial, nhịp điệu khoảng trắng, typography sạch |
| Thiết kế tinh gọn | `https://kage.design` | Tham khảo phân cấp thị giác, landing page sắc nét |
| UI App thực tế | `https://appshot.gallery` | Màn hình SaaS, onboarding, empty state, mobile UI |
| Pattern Component | `https://component.gallery` | So sánh chuẩn mực Table, Filter, Tabs, Modal giữa các Design System |
| Tham chiếu màn hình web | `https://styles.refero.design` | Flow sản phẩm, pricing, dashboard, settings thực tế |
| Asset & Minh họa | `https://kitbitz.art` | Bộ minh họa/icon đồng bộ phong cách sản phẩm |
| Icon 3D tiết chế | `https://3dicons.co` | Icon 3D sạch cho hero/feature card (dùng tiết chế, đúng ngữ cảnh) |
| Bản đồ UI cho React/shadcn | `https://mapcn.vercel.app` (hoặc tìm `mapcn`) | Component bản đồ sạch tích hợp sẵn với Tailwind/shadcn |

## 2. Cách dùng Playwright MCP chụp layout tham khảo
1. Chỉ chụp **khi cần đối chiếu cấu trúc bố cục/tỷ lệ lưới**, không sao chép thương hiệu hay copy chữ của bên thứ 3.
2. Dùng `Playwright MCP` mở trang gallery hoặc trang mẫu ở `1440x900`, chụp screenshot hoặc đọc cấu trúc section (`header`, `hero`, `grid`, `table`, `footer`).
3. Chuyển hóa thành đặc tả riêng trong `.bangiao/ui-spec.md` và token thuộc `DESIGN.md` của dự án.
