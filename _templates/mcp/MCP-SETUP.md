# Hướng dẫn cài đặt & quản lý MCP cho Google Antigravity IDE (Windows)

Để Antigravity chạy nhanh và không quá tải context (khuyến nghị giữ tổng số tool đang bật ở mức gọn), bộ MCP được tách thành **3 MCP Lõi** (`mcp_core.json`) và **6 MCP Tùy chọn** (`mcp_optional.json`).

---

## 1. 3 MCP Lõi (Luôn bật toàn máy)

Cấu hình nằm trong `_templates/mcp/mcp_core.json` và được cài vào `C:\Users\<USERNAME>\.gemini\config\mcp_config.json`:

| MCP | Vai trò | Lệnh chạy thật trên Windows | Điều kiện |
|---|---|---|---|
| `context7` | Tra cứu tài liệu thư viện/framework bản mới nhất | `npx -y @upstash/context7-mcp@latest` | Node.js >= 20 |
| `serena` | Đọc cấu trúc AST/symbol, refactor, tìm caller | `uvx -p 3.13 --from git+https://github.com/oraios/serena serena start-mcp-server --context=antigravity` | `uv` / `uvx` (Python 3.13 tự tải bởi `uv`) |
| `playwright` | Tự động mở trình duyệt, test luồng E2E, chụp layout | `npx -y @playwright/mcp@latest` | Node.js >= 20 |

> **Mẹo tăng tốc Serena:** Nếu muốn `serena` khởi động nhanh hơn mỗi lần mở IDE (không sync lại repo git), chạy một lần:
> `uv tool install -p 3.13 serena-agent` rồi đổi `"command": "serena"`, `"args": ["start-mcp-server", "--context=antigravity"]`.

---

## 2. 6 MCP Tùy chọn (Bật theo loại dự án qua `-McpPreset`)

Cấu hình nằm trong `_templates/mcp/mcp_optional.json`:

| Preset (`install.ps1`) | MCP được gộp vào `.agents/mcp_config.json` của dự án |
|---|---|
| `core` | `context7`, `serena`, `playwright` |
| `frontend` | `core` + `shadcn`, `21st`, `figma`, `chrome-devtools` |
| `fullstack` | `core` + `shadcn`, `21st`, `chrome-devtools`, `supabase`, `github` |
| `all` | Tất cả 9 MCP (3 lõi + 6 tùy chọn) |

---

## 3. Cách lấy Token / API Key & thiết lập trên Windows

Đặt biến môi trường User trên Windows (PowerShell — mở terminal mới để nhận biến):

```powershell
[Environment]::SetEnvironmentVariable("TWENTYFIRST_TOKEN", "21st_sk_...", "User")
[Environment]::SetEnvironmentVariable("GITHUB_PERSONAL_ACCESS_TOKEN", "ghp_...", "User")
```

Chi tiết từng MCP tùy chọn:

1. **`shadcn`** (`npx -y shadcn@latest mcp`): Không cần API key. Tự đọc `components.json` của dự án để tìm và cài component.
2. **`21st`** (`https://21st.dev/api/mcp`): Cần `TWENTYFIRST_TOKEN` (dạng `21st_sk_...`). Lấy tại `https://21st.dev/mcp` hoặc `https://21st.dev/settings/api-keys`.
3. **`figma`** (`https://mcp.figma.com/mcp`): Không cần hardcode key — dùng OAuth trực tiếp trong Antigravity hoặc đăng nhập khi được nhắc.
4. **`chrome-devtools`** (`npx -y chrome-devtools-mcp@latest`): Không cần key. Nếu muốn gắn vào trình duyệt debug sẵn của Antigravity, thêm arg `"--browser-url=http://127.0.0.1:9222"`.
5. **`supabase`** (`https://mcp.supabase.com/mcp`): Mặc định đăng nhập OAuth 2.1 qua trình duyệt và chọn Organization/Project. Nếu chạy local CLI dùng `http://localhost:54321/mcp`; nếu muốn dùng PAT qua stdio, chạy `npx -y @supabase/mcp-server-supabase@latest` với biến `SUPABASE_ACCESS_TOKEN`.
6. **`github`** (`https://api.githubcopilot.com/mcp/`): Tạo Personal Access Token tại `https://github.com/settings/tokens` (scope tối thiểu: `repo`, `read:org`, `read:user`) và gán vào `GITHUB_PERSONAL_ACCESS_TOKEN`.

---

## 4. Bật/tắt nhanh trong Antigravity IDE

- Mở menu **`...` (Additional Options) → `MCP Servers` → `Manage MCP Servers` → `View raw config`** để kiểm tra `C:\Users\<USERNAME>\.gemini\config\mcp_config.json`.
- Sau khi sửa config hoặc đặt biến môi trường mới, **khởi động lại Antigravity** để nạp lại danh sách tool.
- Khởi động `serena` ở global config: ở đầu phiên làm việc, nhắc agent *"Activate the current project using serena's activation tool"*.
