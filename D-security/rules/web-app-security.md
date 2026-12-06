# Quy chuẩn Bảo mật Ứng dụng Web (D-security)

- **Chống IDOR / BOLA:** Mọi route/action thao tác theo `id` (đơn hàng, hóa đơn, hồ sơ, file) bắt buộc kiểm tra quyền sở hữu (`org_id` / `user_id` lấy từ session đã xác thực), không tin tưởng ID gửi từ body/query.
- **Chống Injection & XSS:**
  - Tuyệt đối dùng parameterized query / ORM bind params (chống SQLi); với WordPress bắt buộc `$wpdb->prepare(...)`.
  - Cấm `dangerouslySetInnerHTML`, `innerHTML`, `eval()` với dữ liệu chưa qua sanitize (hoặc bắt buộc DOMPurify / `wp_kses_post`).
- **Xác thực Webhook & CSRF:**
  - Mọi Webhook bên thứ ba (Stripe, PayOS, Supabase, GitHub...) bắt buộc verify chữ ký HMAC/signature bằng so sánh constant-time trên raw body trước khi xử lý.
  - Bật CSRF/Nonce cho form truyền thống (`wp_verify_nonce`), cookie session đặt `HttpOnly`, `Secure`, `SameSite=Lax` (hoặc `Strict`).
- **Rate Limiting & Headers:** Áp dụng rate limit cho login, OTP, quên mật khẩu, tạo thanh toán và AI chat endpoint; cấu hình Security Headers (`CSP`, `X-Frame-Options`, `X-Content-Type-Options`).
- **Quản lý CVE:** Không dùng thư viện dính lỗ hổng Critical/High có khai thác thực tế (`npm audit --audit-level=high` / `pip-audit`).
