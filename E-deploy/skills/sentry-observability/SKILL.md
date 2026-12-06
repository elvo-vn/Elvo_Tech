---
name: sentry-observability
description: >-
  Tích hợp giám sát lỗi và hiệu năng (Sentry) cho Next.js, Static Web và Python API:
  cấu hình DSN, source maps, ẩn PII và thiết lập cảnh báo 5xx.
---

# Giám sát Sản phẩm với Sentry Observability

## 1. Biến môi trường chuẩn (không hardcode)
- `SENTRY_DSN` (hoặc `NEXT_PUBLIC_SENTRY_DSN` nếu cần báo lỗi phía browser — DSN chỉ định danh project, không phải secret).
- `SENTRY_AUTH_TOKEN` (chỉ đặt trong CI/CD hoặc Vercel secret env để upload source maps khi build).

## 2. Thực hành chuẩn theo Stack
- **Next.js (`@sentry/nextjs`):** Dùng `context7` tra cấu hình mới nhất (`instrumentation.ts` + `onRequestError` cho Next.js 15+), cấu hình `tracesSampleRate` hợp lý (ví dụ `0.1` ở production để tránh tốn quota).
- **Python (`sentry-sdk[fastapi]`):** Khởi tạo `sentry_sdk.init(dsn=os.environ.get("SENTRY_DSN"), send_default_pii=False)` trước khi tạo app FastAPI.
- **Bảo vệ quyền riêng tư (PII):** Mặc định `send_default_pii: false`; lọc bỏ token, password, header `Authorization`, cookie trong `beforeSend`.

## 3. Kiểm tra trước khi lên Production
- Gửi 1 lỗi thử nghiệm ở môi trường staging (hoặc kiểm tra Sentry initialization logs), xác nhận stacktrace giải mã đúng dòng code nhờ source maps.
