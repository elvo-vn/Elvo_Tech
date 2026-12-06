# Kết quả kiểm thử Phát hành (`.bangiao/ket-qua-test.md`)

## 1. Kiểm tra Production Build & Config
- **Production build local** (`npm run build` / `uv run pytest` / `php -l`): *(PASS / FAIL)*
- **Kiểm tra cú pháp CI YAML & JSON config:** *(PASS / FAIL)*

## 2. Kiểm tra Biến Môi trường & Secret
- Đối chiếu `.env.example` với code: *(Đủ / Thiếu biến nào)*
- Quét secret trong file cấu hình deploy: *(PASS — không lộ)*

## 3. Healthcheck & Smoke Test (Local / Preview)
- `/api/health` hoặc trang chủ: *(Status `200`)*
- Luồng cốt lõi & Console errors: *(PASS / FAIL)*

## 4. Kết luận QA
- **Trạng thái:** `PASS` / `FAIL`
