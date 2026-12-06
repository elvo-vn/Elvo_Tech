---
name: ship-deploy
description: Chạy dây chuyền 4 agent nối ca mảng Release/Deploy (planner -> coder -> tester -> reviewer) qua .bangiao/.
---

# Lệnh `/ship-deploy` — Dây chuyền 4 Agent Phát hành

Thực thi tuần tự từ Bước 0 đến Bước 4. **TUYỆT ĐỐI không tự `git merge`, `git push`, tạo Pull Request hay tự ý deploy production.**

## Bước 0: Kiểm tra an toàn & Khởi tạo
1. Kiểm tra nhánh Git (`git branch --show-current`). Nếu đang ở `main` hoặc `master`, **DỪNG NGAY**.
2. Dọn sạch tệp bàn giao cũ trong `.bangiao/`.
3. Đọc `AGENTS.md` để nắm `STACK_PROFILE` và `PROJECT_TYPE`.

## Bước 1: `e-deploy-planner`
- Kích hoạt `e-deploy-planner` khảo sát CI/CD, env, observability và lập kế hoạch vào `.bangiao/ke-hoach.md`.
- Nếu có **`CÂU HỎI CÒN BỎ NGỎ`**, **DỪNG DÂY CHUYỀN** để hỏi người dùng.

## Bước 2: `e-deploy-coder`
- Kích hoạt `e-deploy-coder` cấu hình CI Quality Gate, deploy config, Sentry, `.bangiao/release-runbook.md` và `.bangiao/client-handover.md`, ghi `.bangiao/thay-doi.md`.

## Bước 3: `e-deploy-tester`
- Kích hoạt `e-deploy-tester` chạy production build thử, kiểm tra env/YAML/healthcheck và ghi `.bangiao/ket-qua-test.md`.
- Nếu build fail hoặc thiếu env/secret lộ, dừng ngay.

## Bước 4: `e-deploy-reviewer`
- Kích hoạt `e-deploy-reviewer` đọc diff và 3 file `.bangiao/`, xuất `.bangiao/danh-gia.md` mở đầu bằng `PHAN QUYET: CHOT | CAN SUA | CHAN`.
- Hiển thị `.bangiao/danh-gia.md` để người dùng tự quyết định đẩy code & deploy.
