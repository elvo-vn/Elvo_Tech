# Kết quả kiểm thử Backend (`.bangiao/ket-qua-test.md`)

## 1. Kiểm tra tĩnh & Dead Code
- `lint` (`npm run lint` / `uv run ruff check .` / `php -l`): *(PASS / FAIL)*
- `typecheck` (`npx tsc --noEmit` / `mypy`): *(PASS / FAIL)*
- `dead-code` (`npx knip` / `uv run vulture . --min-confidence 80`): *(PASS / FAIL)*

## 2. Kết quả Test Hành vi (`Vitest` / `pytest`)
- **Lệnh chạy:**
- **Happy path:**
- **Edge case:**
- **Failure case (401 / 403 / 400):**

## 3. Quét Secret nhanh
- `gitleaks detect --no-git`: *(PASS / SKIPPED — ghi rõ)*

## 4. Kết luận QA
- **Trạng thái:** `PASS` / `FAIL`
