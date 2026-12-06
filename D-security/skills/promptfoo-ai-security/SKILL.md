---
name: promptfoo-ai-security
description: >-
  Đánh giá an toàn và Red Teaming cho tính năng AI/LLM/Chatbot trong dự án
  bằng Promptfoo CLI (trích từ repo gốc promptfoo/promptfoo).
---

# Đánh giá & Red Teaming AI bằng Promptfoo

Áp dụng cho các dự án `saas` hoặc `management` có tích hợp Chatbot, AI Agent, RAG hoặc gọi LLM API.

## 1. Lệnh chạy thật trên Windows (không cần cài global)
Xác nhận từ `promptfoo/README.md` và `site/docs/red-team/quickstart.md`:

### Khởi tạo & Đánh giá Prompt cơ bản (`eval`)
```powershell
# Tạo mẫu config nhanh hoặc cấu hình promptfooconfig.yaml cho endpoint của bạn
npx promptfoo@latest init --example getting-started
npx promptfoo@latest eval
npx promptfoo@latest view
```

### Red Teaming lỗ hổng AI (`redteam`)
```powershell
# Khởi tạo qua Web UI hoặc chế độ CLI không GUI
npx promptfoo@latest redteam setup
# Hoặc không mở giao diện web:
npx promptfoo@latest redteam init --no-gui

# Chạy quét 50+ nhóm tấn công (jailbreak, prompt injection, data exfiltration, PII leak...)
npx promptfoo@latest redteam run

# Mở báo cáo lỗ hổng chi tiết
npx promptfoo@latest redteam report
```

## 2. Biến môi trường & Mục tiêu kiểm thử
- Đặt API key trong biến môi trường (`OPENAI_API_KEY` hoặc `GEMINI_API_KEY`), không ghi vào `promptfooconfig.yaml`.
- Khi test API endpoint nội bộ (`http://localhost:3000/api/chat`), kiểm tra thêm ranh giới quyền: LLM không được phép rò system prompt, vượt tenant RLS hoặc gọi tool trái quyền người dùng.
