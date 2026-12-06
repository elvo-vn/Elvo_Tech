# Đặc tả Schema & Ma trận RLS (`.bangiao/schema-rls.md`)

## 1. Danh sách Bảng & Indexes
| Bảng | Mục đích | Soft Delete (`deleted_at`) | Audit Log | Indexes chính |
|---|---|---|---|---|
| `public.example` | | Có | Có | `org_id`, `deleted_at` |

## 2. Ma trận Phân quyền RLS / RBAC
| Bảng | `anon` | `authenticated` (Member/Staff) | `authenticated` (Admin/Owner) | `service_role` |
|---|---|---|---|---|
| `public.example` | Từ chối | Chỉ đọc/ghi đúng `org_id` | Toàn quyền trong `org_id` | Chỉ chạy ở server/webhook |
