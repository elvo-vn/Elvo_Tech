PHAN QUYET: CHOT

## 1. Điểm đạt
- 100% bảng `public` đã bật RLS với policy kiểm tra `org_id` và role chặt chẽ.
- Đã có Soft Delete (`deleted_at`), `audit_logs`, đầy đủ index FK và rollback script.
- Kết quả kiểm thử cô lập tenant và advisors trong `.bangiao/ket-qua-test.md` đạt chuẩn.

## 2. Vấn đề phát hiện (kèm bảng/file/dòng)
- Không có lỗi chặn phát hành.

## 3. Việc cần làm tiếp theo
- Người dùng duyệt diff migration trước khi áp dụng lên staging/production.
