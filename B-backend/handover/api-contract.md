# Đặc tả API Contract (`.bangiao/api-contract.md`)

| Method / Action | Endpoint / Tên hàm | Auth & Role yêu cầu | Input Schema (`Zod` / `Pydantic`) | Response & Error Codes |
|---|---|---|---|---|
| `POST` | `/api/example` | User thuộc `org_id` | `{ name: string }` | `201` / `400` / `401` / `403` |
