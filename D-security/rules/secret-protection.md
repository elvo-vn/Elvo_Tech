# Quy chuẩn Bảo vệ Secret & Biến Môi trường (D-security)

- **Cấm Hardcode Secret:** Tuyệt đối không ghi API key, JWT secret, `SUPABASE_SERVICE_ROLE_KEY`, database URL có mật khẩu, hoặc PAT token trực tiếp vào mã nguồn, file test, hay `.agents/mcp_config.json`.
- **Chỉ dùng biến môi trường:**
  - Trong template config dùng placeholder `${ENV_VAR_NAME}` hoặc file `.env.example` chỉ chứa tên biến.
  - Phía client (`NEXT_PUBLIC_*`, `VITE_*`) chỉ chứa public key; cấm tuyệt đối lộ `service_role`, secret webhook hoặc AI provider key xuống bundle trình duyệt.
- **Bảo vệ `.gitignore`:** Đảm bảo `.env`, `.env.*`, `*.pem`, `*.key`, `credentials*.json` (trừ `.env.example`) luôn nằm trong `.gitignore`.
- **Xử lý khi phát hiện rò rỉ:** Nếu `gitleaks` phát hiện secret từng commit vào Git, coi như đã lộ — bắt buộc **thu hồi & tạo key mới (rotate)** ngay, không chỉ xóa ở commit mới nhất.
