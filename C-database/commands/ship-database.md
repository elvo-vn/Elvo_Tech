---
name: ship-database
description: Chạy dây chuyền 4 agent nối ca mảng Database (planner -> coder -> tester -> reviewer) qua .bangiao/.
---

# Lệnh `/ship-database` — Dây chuyền 4 Agent Database

Thực thi một mạch từ Bước 0 đến Bước 4. **TUYỆT ĐỐI không tự `git merge`, `git push` hoặc tạo Pull Request.**

## Bước 0: Kiểm tra an toàn & Khởi tạo
1. Kiểm tra nhánh Git hiện tại (`git branch --show-current`). Nếu đang ở `main` hoặc `master`, **DỪNG NGAY**.
2. Dọn sạch tệp bàn giao cũ trong `.bangiao/`.
3. Đọc `AGENTS.md` để nắm `STACK_PROFILE` và `PROJECT_TYPE`.

## Bước 1: `c-database-planner`
- Kích hoạt `c-database-planner` kiểm tra schema/RLS hiện tại và thiết kế migration + rollback vào `.bangiao/ke-hoach.md`.
- Nếu có **`CÂU HỎI CÒN BỎ NGỎ`**, **DỪNG DÂY CHUYỀN** để hỏi người dùng.

## Bước 2: `c-database-coder`
- Kích hoạt `c-database-coder` viết SQL migration, RLS policies, index, rollback và cập nhật types, ghi vào `.bangiao/thay-doi.md`.

## Bước 3: `c-database-tester`
- Kích hoạt `c-database-tester` kiểm tra migration, test cô lập đa tenant RLS/RBAC, audit/soft-delete và Supabase advisors, ghi `.bangiao/ket-qua-test.md`.
- Gặp lỗi RLS hở hoặc migration lỗi là dừng ngay.

## Bước 4: `c-database-reviewer`
- Kích hoạt `c-database-reviewer` rà soát `git diff` và 3 file `.bangiao/`, xuất `.bangiao/danh-gia.md` mở đầu bằng `PHAN QUYET: CHOT | CAN SUA | CHAN`.
- Hiển thị `.bangiao/danh-gia.md` cho người dùng duyệt.
