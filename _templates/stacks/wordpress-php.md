# Stack Profile: WordPress / PHP (`wordpress-php`)

## Kiến trúc chuẩn
- **Cấu trúc Theme / Plugin:** Tuân thủ WordPress Template Hierarchy hoặc Block Theme (`theme.json`, `templates/`, `parts/`, `patterns/`). Tách logic nghiệp vụ vào plugin hoặc `inc/` rõ ràng, không nhồi logic DB vào template view.
- **Bảo mật bắt buộc:**
  - Luôn verify Nonce (`wp_verify_nonce` / `check_ajax_referer`) và phân quyền (`current_user_can(...)`) cho mọi form/AJAX/REST endpoint.
  - Sanitize toàn bộ input (`sanitize_text_field`, `absint`, `sanitize_email`, `wp_kses_post`).
  - Escape toàn bộ output (`esc_html`, `esc_attr`, `esc_url`, `esc_textarea`).
  - Truy vấn SQL tùy chỉnh bắt buộc dùng `$wpdb->prepare(...)`, cấm nối chuỗi SQL.
- **SEO & Tốc độ:** Tương thích schema/breadcrumb, tối ưu asset enqueue (`wp_enqueue_script` với `defer`/`strategy`), tránh plugin thừa gây chậm TTFB/LCP.

## Lệnh kiểm thử & chất lượng bắt buộc
- Kiểm tra cú pháp PHP mọi file thay đổi: `php -l <file.php>`
- Nếu có `composer.json` / PHPCS / PHPStan: `composer test` hoặc `vendor/bin/phpcs`
- Kiểm tra giao diện thực tế, console & responsive bằng `Playwright MCP` / `Chrome DevTools MCP`.
