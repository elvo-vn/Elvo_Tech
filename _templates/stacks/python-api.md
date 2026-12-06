# Stack Profile: Python API (`python-api`)

## Kiến trúc chuẩn
- **Framework:** FastAPI / Django / Litestar dùng Python `>=3.11`, quản lý phụ thuộc bằng `uv` (`pyproject.toml` + `uv.lock`).
- **Validation & Contracts:** Pydantic v2 schemas tách riêng input/output (`CreateDTO`, `UpdateDTO`, `ResponseDTO`), status code RESTful chuẩn, OpenAPI docs sạch, xử lý lỗi tập trung không rò stacktrace ra production.
- **Async & DB Safety:** Không gọi blocking I/O trong `async def`, dùng parameterized query (SQLAlchemy/psycopg) hoặc migration (`alembic`), bắt buộc transaction cho thao tác multi-write.
- **Bảo mật:** JWT/Session kiểm tra ở dependency layer, kiểm tra quyền sở hữu tài nguyên (chống IDOR), xác thực HMAC chữ ký webhook, không lưu secret trong code.

## Lệnh kiểm thử & chất lượng bắt buộc
- Lint & format: `uv run ruff check .`
- Typecheck (nếu cấu hình): `uv run mypy .` hoặc `pyright`
- Test hành vi (happy path, edge case, failure case): `uv run pytest`
- Quét dead code Python: `uv run vulture . --min-confidence 80`
- Quét secret: `gitleaks detect --no-git` (nếu cài)
