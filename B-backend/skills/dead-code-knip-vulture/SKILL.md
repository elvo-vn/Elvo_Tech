---
name: dead-code-knip-vulture
description: >-
  Quy trình quét và dọn sạch code dư, export mồ côi, file không sử dụng và dependency thừa
  bằng Knip (JS/TS) và Vulture (Python).
---

# Dọn Code Dư với Knip & Vulture

## 1. Dự án JavaScript / TypeScript (`Knip`)
Chạy kiểm tra toàn dự án:
```powershell
npx knip
```
Nếu dự án chưa cài sẵn `knip` trong `devDependencies`, `npx knip` sẽ hỏi hoặc tải tạm — để chạy mượt trên CI/Antigravity, ưu tiên thêm `knip` vào `devDependencies` hoặc cấu hình `knip.json` cho đường dẫn Next.js (`app/**`, `src/**`).
- Rà kỹ danh sách: Unused files, Unused dependencies, Unused exports, Unused types.
- Xác nhận bằng `serena` (`find_referencing_symbols`) trước khi xóa file/export.

## 2. Dự án Python (`Vulture`)
Chạy quét với ngưỡng tin cậy cao để hạn chế false positive:
```powershell
uv run vulture . --min-confidence 80
```
- Với route handler FastAPI / Pydantic model được framework gọi ngầm, có thể tạo `vulture_whitelist.py` thay vì tắt kiểm tra toàn cục.

## 3. Nguyên tắc sau khi dọn
Chạy lại `lint`, `typecheck` và `test` sau mỗi lần xóa dead code để chắc chắn không làm gãy import động.
