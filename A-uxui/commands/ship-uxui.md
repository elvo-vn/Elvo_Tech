---
name: ship-uxui
description: Chạy dây chuyền 4 agent nối ca mảng UI/UX (planner -> coder -> tester -> reviewer) qua sổ bàn giao .bangiao/.
---

# Lệnh `/ship-uxui` — Dây chuyền 4 Agent UI/UX

Thực thi tuần tự một mạch từ Bước 0 đến Bước 4. **TUYỆT ĐỐI không tự `git merge`, `git push` hoặc tạo Pull Request.**

## Bước 0: Kiểm tra an toàn & Khởi tạo phiên
1. Kiểm tra nhánh Git hiện tại (`git branch --show-current`). Nếu đang ở `main` hoặc `master`, **DỪNG NGAY** và yêu cầu người dùng tách nhánh feature trước.
2. Dọn sạch các tệp bàn giao cũ trong `.bangiao/` (giữ lại thư mục `.bangiao/`).
3. Đọc `AGENTS.md` để lấy `STACK_PROFILE`, `PROJECT_TYPE` và đọc `DESIGN.md` (nếu có).

## Bước 1: `a-uxui-planner`
- Kích hoạt agent `a-uxui-planner` phân tích yêu cầu và code hiện tại, ghi bản thiết kế vào `.bangiao/ke-hoach.md`.
- Nếu đầu file `.bangiao/ke-hoach.md` có **`CÂU HỎI CÒN BỎ NGỎ`**, **DỪNG DÂY CHUYỀN**, hiển thị câu hỏi cho người dùng và không chạy Bước 2.

## Bước 2: `a-uxui-coder`
- Kích hoạt agent `a-uxui-coder` thi công đúng phạm vi trong `.bangiao/ke-hoach.md`, tuân thủ `DESIGN.md` và `00-stack-profile.md`, rồi ghi kết quả vào `.bangiao/thay-doi.md`.

## Bước 3: `a-uxui-tester`
- Kích hoạt agent `a-uxui-tester` chạy `designmd lint`, lint/typecheck, test hành vi, `knip` và kiểm thử UI bằng `Playwright`/`Chrome DevTools MCP`, ghi vào `.bangiao/ket-qua-test.md`.
- Nếu có lỗi nghiêm trọng, dừng lại báo lỗi (có thể cho phép quay vòng sửa tối đa 1 lần theo chỉ đạo hoặc trả về người dùng).

## Bước 4: `a-uxui-reviewer`
- Kích hoạt agent `a-uxui-reviewer` đọc diff và 3 file `.bangiao/`, xuất `.bangiao/danh-gia.md` bắt đầu bằng `PHAN QUYET: CHOT` / `PHAN QUYET: CAN SUA` / `PHAN QUYET: CHAN`.
- Hiển thị toàn bộ nội dung `.bangiao/danh-gia.md` cho người dùng tự quyết định bước commit/PR.
