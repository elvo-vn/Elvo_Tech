# Quy chuẩn Dọn Code Dư & Gọn Nhẹ (B-backend)

- **Zero Dead Code:** Không giữ lại hàm không còn caller, biến/import không dùng, type/export mồ côi, endpoint thử nghiệm, hoặc file backup tạm.
- **Không phụ thuộc thừa:** Không cài package mới cho những việc làm gọn được bằng standard library hoặc helper sẵn có trong dự án.
- **Xác minh bằng công cụ thật:**
  - Dự án JS/TS (`nextjs-supabase`, frontend): chạy `npx knip` để phát hiện file, export và dependency dư.
  - Dự án Python (`python-api`): chạy `uv run vulture . --min-confidence 80` (hoặc `vulture .`) để tìm mã chết.
- **Kiểm soát caller trước khi sửa/xóa:** Dùng `serena` (`find_referencing_symbols`) rà toàn bộ nơi gọi trước khi đổi chữ ký hàm hoặc xóa symbol.
