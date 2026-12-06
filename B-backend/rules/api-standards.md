# Quy chuẩn API & Backend (B-backend)

- **Validate tại ranh giới tin cậy (Trust Boundaries):**
  - Mọi Route Handler, Server Action, REST/RPC endpoint phải validate đầu vào bằng schema chặt (`Zod` cho JS/TS, `Pydantic v2` cho Python, `sanitize_*` + `wp_verify_nonce` cho WordPress/PHP).
  - Không tin cậy `user_id`, `org_id`, `role`, `price` gửi từ client — luôn lấy danh tính từ session/JWT phía server và tính toán giá/quyền từ nguồn DB.
- **Kiểm soát đồng thời & Giao dịch (Concurrency & Atomicity):**
  - Thao tác ghi nhiều bảng, trừ tồn kho (POS/ERP), hoặc cộng/trừ số dư bắt buộc dùng transaction hoặc atomic update.
  - Endpoint thanh toán/webhook phải có idempotency key và verify chữ ký.
- **Xử lý lỗi & Contract rõ ràng:**
  - Dùng HTTP status code chuẩn (`400`, `401`, `403`, `404`, `409`, `422`, `500`), trả JSON lỗi nhất quán, tuyệt đối không rò stacktrace hay câu SQL ra response production.
  - Không dùng API deprecated — kiểm chứng cú pháp thư viện mới qua `context7` MCP.
