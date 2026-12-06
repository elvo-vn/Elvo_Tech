---
name: validation-testing
description: >-
  Thiết kế validate đầu vào (Zod/Pydantic/WordPress) và kiểm thử hành vi backend
  gồm happy path, edge case và >= 1 failure case bằng Vitest/pytest.
---

# Validate Đầu vào & Kiểm thử Hành vi Backend

## 1. Chuẩn Schema theo Stack
- **Next.js / TypeScript:** Dùng `zod` với `.safeParse(payload)`. Trả `400` hoặc `422` kèm thông báo trường lỗi rõ ràng (không lộ internal stack).
- **Python (`python-api`):** Dùng `Pydantic v2` (`BaseModel`, `Field`, `model_validator`). Tách riêng `InputSchema` và `ResponseSchema`.
- **WordPress / PHP:** Kiểm tra `wp_verify_nonce()` + `current_user_can()`, ép kiểu và sanitize (`absint`, `sanitize_text_field`, `sanitize_email`).

## 2. Bộ Test Hành vi Tối thiểu (`Vitest` / `pytest`)
Mỗi endpoint hoặc service nghiệp vụ mới bắt buộc có ít nhất 3 ca test:
1. **Happy path:** Đầu vào hợp lệ, người dùng đúng quyền → trả status `200`/`201` và đúng dữ liệu.
2. **Edge case:** Danh sách rỗng, giới hạn phân trang (`limit=0` hoặc quá lớn), thao tác lặp lại (idempotency), hoặc giá trị biên.
3. **Failure case (>= 1 ca):** Thiếu auth (`401`), truy cập dữ liệu tenant/user khác — IDOR (`403`), hoặc payload sai kiểu (`400`/`422`).

## 3. Lệnh chạy thật
- JS/TS: `npx vitest run` (hoặc `npm test`)
- Python: `uv run pytest -q`
- PHP: `Get-ChildItem -Recurse -Filter *.php | ForEach-Object { php -l $_.FullName }`
