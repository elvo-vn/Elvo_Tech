# Quy chuẩn SEO, Metadata & Hiệu năng (`PROJECT_TYPE: website`)

Áp dụng cho `website` (Landing Page, Website doanh nghiệp, Blog/Showcase) và trang public của `saas`:

- **Metadata & Semantic HTML:**
  - Mỗi trang chỉ có duy nhất một thẻ `<h1>`, thứ tự heading `h1 -> h2 -> h3` không nhảy cóc; dùng đúng `<header>`, `<nav>`, `<main>`, `<article>`, `<footer>`.
  - Đầy đủ `<title>` (50–60 ký tự), `<meta name="description">` (140–160 ký tự), `canonical`, OpenGraph (`og:title`, `og:description`, `og:image`), Twitter Card, và `robots.txt` + `sitemap.xml`.
- **Structured Data (JSON-LD):**
  - Nhúng JSON-LD hợp lệ theo ngữ cảnh (`Organization`, `LocalBusiness`, `Product`, `FAQPage`, `BreadcrumbList`).
- **Core Web Vitals (LCP / CLS / INP):**
  - Ảnh Hero đặt `fetchpriority="high"`, tuyệt đối khai báo `width` & `height` (hoặc `aspect-ratio`) để CLS ≈ `0`.
  - Ảnh dưới fold dùng `loading="lazy"`; font dùng `font-display: swap`; tránh JS block render trên đầu trang.
