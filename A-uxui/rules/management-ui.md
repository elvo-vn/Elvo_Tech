# Quy chuẩn Giao diện Quản trị & SaaS (`PROJECT_TYPE: management` / `saas`)

Áp dụng bắt buộc khi `AGENTS.md` khai báo `PROJECT_TYPE` là `management` (ERP/CRM/POS) hoặc `saas`:

- **Bảng dữ liệu dùng TanStack Table:**
  - Hỗ trợ sort cột, lọc (filter/search), phân trang (server-side khi dữ liệu lớn), chọn nhiều dòng (`bulk actions`), và ẩn/hiện cột nếu bảng nhiều trường.
  - Số tiền, số lượng, ID, ngày giờ phải bật `font-variant-numeric: tabular-nums` và căn phải đối với cột số.
- **Biểu đồ & KPI dùng Recharts:**
  - Mọi biểu đồ dùng `Recharts` kèm `ResponsiveContainer`, tooltip rõ đơn vị, trục đọc được trên mobile/desktop, không hiển thị số thô vô hồn thiếu ngữ cảnh so sánh.
- **Tác vụ vận hành nhanh:**
  - Đầy đủ Drawer/Dialog xác nhận cho thao tác xóa/hủy, phản hồi optimistic hoặc spinner rõ ràng chống double-submit.
  - Phím tắt tìm kiếm nhanh (`/` hoặc `Ctrl+K` khi phù hợp), breadcrumb định vị trang, không vỡ layout ở `1280px` và `390px`.
