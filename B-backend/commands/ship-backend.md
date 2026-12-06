---
name: ship-backend
description: Chạy dây chuyền 4 agent nối ca mảng Backend (planner -> coder -> tester -> reviewer) qua .bangiao/.
---

# Lệnh `/ship-backend` — Dây chuyền 4 Agent Backend

Thực thi một mạch từ Bước 0 đến Bước 4. **TUYỆT ĐỐI không tự `git merge`, `git push` hoặc tạo Pull Request.**

## Bước 0: Kiểm tra an toàn & Khởi tạo
1. Kiểm tra nhánh Git hiện tại (`git branch --show-current`). Nếu là `main` hoặc `master`, **DỪNG NGAY** và yêu cầu tách nhánh làm việc.
2. Dọn sạch các tệp bàn giao cũ trong `.bangiao/`.
3. Đọc `AGENTS.md` để xác định `STACK_PROFILE` và `PROJECT_TYPE`.

## Bước 1: `b-backend-planner`
- Kích hoạt `b-backend-planner` tra `context7` + phân tích AST bằng `serena`, ghi kế hoạch ra `.bangiao/ke-hoach.md`.
- Nếu có **`CÂU HỎI CÒN BỎ NGỎ`**, **DỪNG NGAY** để hỏi người dùng.

## Bước 2: `b-backend-coder`
- Kích hoạt `b-backend-coder` thi công đúng kế hoạch, ghi tóm tắt ra `.bangiao/thay-doi.md`.

## Bước 3: `b-backend-tester`
- Kích hoạt `b-backend-tester` chạy test hành vi (happy/edge/failure), lint, typecheck và `knip`/`vulture`, ghi `.bangiao/ket-qua-test.md`.
- Nếu lỗi chặn nghiêm trọng, dừng lại báo ngay.

## Bước 4: `b-backend-reviewer`
- Kích hoạt `b-backend-reviewer` rà `git diff` và 3 file `.bangiao/`, ghi `.bangiao/danh-gia.md` mở đầu bằng `PHAN QUYET: CHOT | CAN SUA | CHAN`.
- Hiển thị nội dung `.bangiao/danh-gia.md` để người dùng quyết định bước tiếp theo.
