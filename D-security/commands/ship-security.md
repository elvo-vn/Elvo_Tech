---
name: ship-security
description: Chạy dây chuyền 4 agent nối ca mảng Security (planner -> coder -> tester -> reviewer) qua .bangiao/.
---

# Lệnh `/ship-security` — Dây chuyền 4 Agent Bảo mật

Thực thi tuần tự từ Bước 0 đến Bước 4. **TUYỆT ĐỐI không tự `git merge`, `git push` hoặc tạo Pull Request.**

## Bước 0: Kiểm tra an toàn & Khởi tạo
1. Kiểm tra nhánh Git (`git branch --show-current`). Nếu là `main` hoặc `master`, **DỪNG NGAY**.
2. Dọn sạch tệp bàn giao cũ trong `.bangiao/`.
3. Đọc `AGENTS.md` để nắm `STACK_PROFILE` và `PROJECT_TYPE`.

## Bước 1: `d-security-planner`
- Kích hoạt `d-security-planner` đánh giá threat model, rà OWASP/IDOR/Secrets/AI và ghi `.bangiao/ke-hoach.md`.
- Nếu có **`CÂU HỎI CÒN BỎ NGỎ`**, **DỪNG DÂY CHUYỀN** để hỏi người dùng.

## Bước 2: `d-security-coder`
- Kích hoạt `d-security-coder` thực hiện bản vá theo kế hoạch, ghi `.bangiao/thay-doi.md`.

## Bước 3: `d-security-tester`
- Kích hoạt `d-security-tester` chạy `gitleaks`, `npm audit` / `semgrep`, security tests (401/403/Webhook/IDOR) và `promptfoo` (nếu có AI), ghi `.bangiao/ket-qua-test.md`.
- Còn lỗ hổng Critical/High hoặc lộ secret là dừng ngay.

## Bước 4: `d-security-reviewer`
- Kích hoạt `d-security-reviewer` đọc diff và 3 file `.bangiao/`, xuất `.bangiao/danh-gia.md` mở đầu bằng `PHAN QUYET: CHOT | CAN SUA | CHAN`.
- Hiển thị `.bangiao/danh-gia.md` cho người dùng quyết định.
