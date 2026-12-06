---
name: pake-desktop-optional
description: >-
  Tùy chọn đóng gói website hoặc bản build tĩnh (dist/) thành ứng dụng desktop nhẹ (MSI/DMG/DEB)
  bằng Pake CLI (trích từ repo gốc tw93/Pake).
---

# Đóng gói Desktop App nhẹ với Pake (Tùy chọn)

Chỉ dùng khi khách hàng hoặc dự án `saas` / `management` yêu cầu file cài đặt desktop (`.msi` trên Windows, `.dmg` trên macOS, `.deb` trên Linux) thay cho Electron nặng nề.

## 1. Điều kiện & Cài đặt (từ `tw93/Pake`)
- Yêu cầu **Node.js `>= 22.12.0`** và **Rust `>= 1.85.0`**.
- Cài đặt CLI:
  ```powershell
  npm install -g pake-cli
  # Hoặc: pnpm install -g pake-cli
  ```

## 2. Lệnh đóng gói thật trên Windows
```powershell
# Đóng gói URL web đang chạy
pake https://example.com --name "MyApp" --width 1280 --height 800

# Đóng gói thư mục build tĩnh cục bộ (bắt buộc có index.html ở gốc, dùng hash routing)
pake ./dist --name "MyTool" --json

# Đóng gói bằng file cấu hình chuẩn cho script/agent (Windows bỏ khung cửa sổ chuẩn nếu cần)
pake --config app.json --json
```
- Flag hữu ích trên Windows: `--hide-window-decorations`, `--icon ./icon.ico`, `--targets msi`.
- Khi gọi từ script/agent, luôn thêm `--json` để nhận kết quả JSON chuẩn `{ok, name, platform, arch, outputs, warnings, error}` trên stdout.

## 3. Giới hạn cần báo trước cho người dùng
- Đóng gói thư mục cục bộ (`./dist`) hiện **chỉ hỗ trợ hash-based routing**, chưa hỗ trợ history-mode SPA routing.
- **Google OAuth** và một số nhà cung cấp SSO có thể chặn đăng nhập bên trong WebView nhúng; cân nhắc `--new-window` / `--safe-domain` hoặc dùng Pake cho URL đã đăng nhập qua browser/cookie phù hợp.
