# Kế hoạch kiểm toán & vá bảo mật (`.bangiao/ke-hoach.md`)

> *(Nếu cần người dùng quyết định chính sách bảo mật hoặc rotate key khẩn cấp, đặt `## CÂU HỎI CÒN BỎ NGỎ` ở đầu file).*

## 1. Thông tin chung
- **Nhiệm vụ:**
- **STACK_PROFILE / PROJECT_TYPE:**

## 2. Phát hiện lỗ hổng cần xử lý (Threat Model)
| Mức độ | Hạng mục (IDOR / XSS / Secret / Webhook / AI) | Vị trí (`file:line`) | Phương án vá |
|---|---|---|---|
| `HIGH` | | | |

## 3. Phạm vi file được phép sửa
- **Chỉnh sửa:**
- **Cấm đụng ngoài phạm vi:**

## 4. Kịch bản kiểm thử bảo mật cho Tester
- [ ] `gitleaks` + `npm audit` / `semgrep` sạch lỗi Critical/High
- [ ] Attack tests: `401` (unauth), `403` (IDOR), `400/401` (bad webhook signature)
- [ ] `promptfoo redteam run` (nếu có AI)
