# Kế hoạch Phát hành & CI/CD (`.bangiao/ke-hoach.md`)

> *(Nếu chưa chốt hạ tầng deploy đích hoặc biến môi trường production, đặt `## CÂU HỎI CÒN BỎ NGỎ` ở đầu file).*

## 1. Thông tin chung
- **Nhiệm vụ:**
- **STACK_PROFILE / PROJECT_TYPE:**
- **Hạ tầng đích (Vercel / VPS / WordPress / Pake):**

## 2. Tệp CI/CD & Cấu hình cần tạo/sửa
- `.github/workflows/quality-gate.yml`:
- Config deploy / Healthcheck / Sentry:
- Cấm đụng ngoài phạm vi:

## 3. Biến môi trường Production (chỉ tên biến)
- `...`

## 4. Phương án Smoke Test & Rollback
- **Smoke test sau deploy:**
- **Rollback khi gặp sự cố:**
