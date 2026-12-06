---
name: design-md
description: >-
  Thiết lập, chuẩn hóa và kiểm tra tệp DESIGN.md theo đặc tả chính thức @google/design.md.
  Dùng khi khởi tạo hệ thống giao diện mới, cập nhật token màu/chữ/motion hoặc lint WCAG contrast.
---

# Quy trình chuẩn hóa `DESIGN.md`

## 1. Cấu trúc chuẩn theo đặc tả `@google/design.md`
Một tệp `DESIGN.md` gồm 2 lớp:
1. **YAML Design Tokens** (trong frontmatter `---` hoặc các block ` ```yaml ` theo từng mục):
   - Nhóm chuẩn: `colors`, `typography`, `rounded`, `spacing`, `motion`, `components`.
   - Cú pháp tham chiếu token: `"{colors.accent}"`, `"{typography.label-sm}"`, `"{rounded.md}"`.
2. **Markdown Prose** theo đúng thứ tự các mục `##`:
   `Overview` → `Colors` → `Typography` → `Layout` → `Elevation & Depth` → `Shapes` → `Motion & Micro-interaction` → `Voice & Content Strategy` → `Components` → `Do's and Don'ts`.

## 2. Lệnh kiểm tra thật trên Windows (PowerShell)
Trên Windows, chạy thẳng `npx @google/design.md` dễ đụng phần mở rộng `.md`. Luôn dùng alias `designmd` đã xác nhận từ repo gốc:

```powershell
# Kiểm tra cú pháp token, tham chiếu và độ tương phản WCAG
npx -p @google/design.md designmd lint DESIGN.md

# So sánh thay đổi token giữa 2 phiên bản DESIGN.md
npx -p @google/design.md designmd diff DESIGN.old.md DESIGN.md
```

## 3. Tiêu chí nghiệm thu
- `summary.errors == 0` khi chạy `designmd lint DESIGN.md`.
- Không tự chế giá trị màu hay font ngoài `DESIGN.md` trong component sản phẩm.
