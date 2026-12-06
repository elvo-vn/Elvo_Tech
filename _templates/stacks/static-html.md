# Stack Profile: Static HTML / Landing Page (`static-html`)

## Kiến trúc chuẩn
- **Cấu trúc mã nguồn:** HTML5 semantic (`header`, `main`, `section`, `article`, `footer`), CSS hiện đại (CSS variables khớp `DESIGN.md` hoặc Tailwind CLI build), Vanilla JS ES6+ mô-đun hóa gọn nhẹ (zero heavy runtime bloat).
- **SEO & Hiệu năng:** Đầy đủ `<title>`, `<meta name="description">`, OpenGraph, Canonical, `sitemap.xml`, `robots.txt`, JSON-LD (`Organization` / `LocalBusiness` / `Product`), ảnh tối ưu kích thước + `loading="lazy"` (trừ ảnh LCP hero đặt `fetchpriority="high"`).
- **Form & Tương tác:** Form liên hệ/lead phải có validation phía client, trạng thái loading/disabled chống double-submit, và endpoint nhận dữ liệu hợp lệ (hoặc Netlify/Formspree/API có honeypot/rate-limit).

## Lệnh kiểm thử & chất lượng bắt buộc
- Kiểm tra cấu trúc & broken links/console errors qua `Playwright MCP` / `Chrome DevTools MCP` ở cả desktop (`1440x900`) và mobile (`390x844`).
- Kiểm tra Design System (nếu có `DESIGN.md`): `npx -p @google/design.md designmd lint DESIGN.md`
- Nếu có `package.json`: chạy `npm run build` / `npx knip` (nếu dùng bundler).
- Đóng gói desktop app (tùy chọn khi khách yêu cầu): `pake ./dist --name TenApp --json`.
