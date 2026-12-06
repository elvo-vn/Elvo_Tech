---
name: gitleaks-semgrep-audit
description: >-
  Quy trình kiểm toán bảo mật mã nguồn tĩnh và chuỗi cung ứng: quét secret bằng Gitleaks,
  quét SAST OWASP bằng Semgrep/Ruff và kiểm tra CVE bằng npm/pip audit.
---

# Kiểm toán Secret, SAST & Dependency CVE

## 1. Quét Secret bằng Gitleaks (Windows / CI)
```powershell
# Quét lịch sử git (nếu đã init git)
gitleaks detect --verbose

# Quét thư mục làm việc hiện tại chưa commit
gitleaks detect --no-git --verbose
```
- Nếu phát hiện token/secret đã lọt vào lịch sử git: bắt buộc **thu hồi & xoay key (rotate)** ngay lập tức.

## 2. Quét Dependency CVE
- **Node.js / Next.js:**
  ```powershell
  npm audit --audit-level=high
  ```
- **Python (`uv`):**
  ```powershell
  uv run pip-audit
  ```

## 3. Quét SAST (Semgrep / Ruff Security)
- **Semgrep (hoặc qua `semgrep` MCP):**
  ```powershell
  semgrep scan --config auto --error
  ```
- **Python Bandit rules tích hợp trong Ruff:**
  ```powershell
  uv run ruff check --select S .
  ```
- Tập trung kiểm tra các nhóm lỗi: `IDOR/BOLA`, `SQL Injection`, `XSS`, `SSRF`, `Hardcoded Secret`, `Missing Webhook Signature`, `Path Traversal`.
