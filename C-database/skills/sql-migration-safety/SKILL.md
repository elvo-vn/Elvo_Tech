---
name: sql-migration-safety
description: >-
  Hướng dẫn viết SQL migration an toàn cho PostgreSQL/Supabase: không lock bảng lâu,
  luôn kèm rollback script, RLS policy đa tenant và partial index cho Soft Delete.
---

# Viết SQL Migration An toàn & Có Rollback

## 1. Template Migration Chuẩn (Multi-tenant + Soft Delete + RLS)
```sql
CREATE TABLE IF NOT EXISTS public.items (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  org_id uuid NOT NULL REFERENCES public.organizations(id) ON DELETE CASCADE,
  name text NOT NULL,
  deleted_at timestamptz NULL,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_items_org_active
  ON public.items(org_id) WHERE deleted_at IS NULL;

ALTER TABLE public.items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "items_select_org_member" ON public.items
  FOR SELECT TO authenticated
  USING (
    deleted_at IS NULL
    AND org_id IN (
      SELECT org_id FROM public.org_members WHERE user_id = (SELECT auth.uid())
    )
  );
```

## 2. Checklist An toàn Migration
- **Không phá hủy dữ liệu:** Tránh `DROP TABLE`/`DROP COLUMN` ngay lập tức; tách 2 bước (ngừng đọc/ghi cột cũ ở code → dọn cột sau).
- **Tránh Table Lock dài:** Với bảng lớn, thêm cột nullable trước rồi backfill theo lô nhỏ; tạo index dùng `CREATE INDEX CONCURRENTLY` (ngoài transaction block).
- **Luôn có Rollback:** Ghi rõ block `-- ROLLBACK:` cuối file migration (hoặc file down riêng) để hoàn tác khi deploy gặp sự cố.
