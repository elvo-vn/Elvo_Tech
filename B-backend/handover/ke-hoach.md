# Kế hoạch thi công Backend (`.bangiao/ke-hoach.md`)

> *(Nếu thiếu thông số nghiệp vụ hoặc API key/contract cần chốt, đặt `## CÂU HỎI CÒN BỎ NGỎ` ở đầu file).*

## 1. Thông tin chung
- **Nhiệm vụ:**
- **STACK_PROFILE / PROJECT_TYPE:**

## 2. Phạm vi & Callers bị ảnh hưởng (từ `serena`)
- **Tạo mới:**
- **Chỉnh sửa:**
- **Danh sách callers đã kiểm tra:**
- **Cấm đụng ngoài phạm vi:**

## 3. Thiết kế API / Logic & Rủi ro Concurrency
- **Contract / Schema (`Zod` / `Pydantic`):**
- **Auth / RBAC / Ownership:**
- **Transaction / Idempotency / Chống N+1:**

## 4. Tiêu chí kiểm thử cho Tester
- [ ] Happy path, Edge case, >= 1 Failure case (401/403/400)
- [ ] Lint + Typecheck + Knip/Vulture đạt chuẩn
