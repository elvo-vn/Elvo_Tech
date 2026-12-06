# Kết quả kiểm thử Bảo mật (`.bangiao/ket-qua-test.md`)

## 1. Secret & Dependency Audit
- `gitleaks detect --no-git`: *(PASS / FAIL / SKIPPED)*
- `npm audit --audit-level=high` / `pip-audit`: *(PASS / FAIL)*
- `semgrep` / `ruff --select S`: *(PASS / FAIL / SKIPPED)*

## 2. Attack & Failure Tests (Âm bản)
- **Unauthenticated access (`401`):** *(PASS — bị chặn)*
- **Cross-tenant / IDOR (`403`):** *(PASS — bị chặn)*
- **Invalid Webhook signature (`400/401`):** *(PASS — bị chặn)*
- **Happy path nghiệp vụ (không bị gãy sau khi vá):** *(PASS)*

## 3. Promptfoo AI Red Team (nếu dự án có AI)
- `npx promptfoo@latest redteam run`: *(PASS / FAIL / N/A)*

## 4. Kết luận QA
- **Trạng thái:** `PASS` / `FAIL`
