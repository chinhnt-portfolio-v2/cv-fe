#import "@preview/modern-cv:0.9.0": *

// Icons are private-use characters. Most exist only in the solid font, which the template does not ask for.
#show regex("\p{Co}"): set text(font: ("Font Awesome 7 Free Solid", "Font Awesome 7 Brands"))

#show: resume.with(
  author: (
    firstname: "Nguyễn Thế",
    lastname: "Chính",
    email: "chinhthee@gmail.com",
    homepage: "https://portfolio.chinhnt.xyz",
    phone: "0566113369",
    github: "chinhnt113",
    address: "Hà Nội",
    positions: (
      "Lập trình viên Fullstack",
    ),
  ),
  keywords: ("Kỹ sư", "Kiến trúc sư"),
  description: "CV đầy đủ của Chính",
  profile-picture: image("profile_ava_1_1.png"),
  date: datetime.today().display(),
  language: "vi",
  colored-headers: true,
  show-footer: false,
  show-address-icon: true,
  paper-size: "us-letter",
  font: ("Roboto", "Source Sans 3", "DejaVu Sans"),
)

= Giới Thiệu

#resume-item[
  Lập trình viên Fullstack với hơn 5 năm làm việc toàn thời gian xây dựng ứng dụng web có khả năng mở rộng, và 8–9 năm kinh nghiệm lập trình. Làm việc với Java Spring Boot và TypeScript (Hono, Node.js) ở backend, React/TypeScript ở frontend. Từ năm 2026 xây dựng các sản phẩm serverless trên AWS (Lambda, SQS, SNS, RDS) với infrastructure as code (Terraform, AWS CDK) cho khách hàng Úc và quốc tế. Có kinh nghiệm với hệ thống nhắn tin (Kafka, RabbitMQ, SQS/SNS) và giao tiếp thời gian thực (WebSocket). Hằng ngày làm việc theo quy trình spec-driven có AI hỗ trợ, với Claude Code và OpenSpec.
]

= Kinh Nghiệm

#resume-entry(
  title: "Lập trình viên Fullstack — Hệ thống Đặt lịch và Thanh toán cho Hộ kinh doanh",
  location: "Evolit Labs",
  date: "11/2026 - Nay",
  description: "Đặt lịch kèm thanh toán trực tuyến · Stripe, Resend, AWS, Neon",
)

#resume-item[
  - Thiết kế luồng đặt lịch và thanh toán trên Stripe Connect: giữ tiền trên thẻ trước, chốt chỗ bằng một thao tác atomic trong PostgreSQL, sau đó mới thu tiền, nên khách không giành được chỗ sẽ không bị trừ tiền.
  - Kiểm chứng dưới tải: 50 kết nối cùng tranh một chỗ, lặp lại 1.000 lần (50.000 lượt), không có lượt đặt trùng nào, phân vị 95 là 7,3 ms trên database local.
  - Chạy 1.000 lượt thanh toán qua Stripe test mode (10 khách cùng trả tiền cho một chỗ, 100 vòng): vòng nào cũng chỉ có đúng một giao dịch được thu và chín khoản giữ thẻ được hủy.
  - Thiết kế chịu lỗi: bước chốt thanh toán idempotent, tiến trình tự xử lý các thanh toán bị gián đoạn, transactional outbox gửi lại email Resend và cập nhật Stripe trong 24 giờ, webhook Stripe được kiểm tra chữ ký và chỉ lưu mỗi sự kiện một lần.
  - Xây dựng Hono API trên AWS Lambda với Neon PostgreSQL và row-level security, cùng portal cho quản trị viên và cho hộ kinh doanh, hạ tầng quản lý bằng Terraform.
]

#resume-entry(
  title: "Lập trình viên Fullstack — Verified, Nền tảng Xác minh Người yêu cầu Bồi thường",
  location: "Evolit Labs",
  date: "10/2026 - Nay",
  description: "Dự án cho một công ty xử lý yêu cầu bồi thường tại Mỹ · lập trình viên chính, ~90% số commit",
)

#resume-item[
  - Chuyển một prototype chỉ chạy trên trình duyệt thành sản phẩm multi-tenant, nơi các công ty marketing gửi hồ sơ người yêu cầu bồi thường và nhân viên xác minh từng giai đoạn trước khi cấp chứng nhận.
  - Xây dựng Hono API trên AWS Lambda với PostgreSQL và Drizzle migrations: phân tách dữ liệu theo tổ chức bằng row-level security, audit trail chỉ ghi thêm, một chính sách phân quyền áp dụng cho mọi route, optimistic concurrency, và tài liệu OpenAPI dùng để sinh typed client cho web app.
  - Xây dựng luồng xử lý hồ sơ: thư viện xác minh dùng chung với bộ câu hỏi định nghĩa dưới dạng dữ liệu, các thao tác hoàn tất/mở lại/duyệt/loại ở từng giai đoạn, ticket, đính chính và thư từ, kiểm tra liên hệ, và chứng nhận mang thương hiệu do server cấp.
  - Xây dựng kho lưu trữ tài liệu trên S3 bucket có mã hóa và versioning: signed upload, thay thế và xóa phiên bản, link xem có hiệu lực năm phút được ghi audit, và content security policy cho origin chứa tài liệu.
  - Dựng môi trường dev và prd bằng Terraform phân lớp: VPC với isolated subnet, PostgreSQL 18 trên RDS, Lambda, và React Router SPA trên CloudFront. Quản lý Auth0 bằng Terraform với post-login action cho role và email MFA, Universal Login mang thương hiệu, custom domain, session policy, và danh bạ người dùng qua Management API.
  - Chuyển style cũ sang Tailwind design token và các UI primitive dùng chung, được kiểm tra bằng bộ screenshot test Playwright.
]

#resume-entry(
  title: "Lập trình viên Fullstack — F&B OS",
  location: "Evolit Labs",
  date: "06/2026 - 10/2026",
  description: "SaaS nhiều sản phẩm cho các cơ sở kinh doanh ăn uống",
)

#resume-item[
  - Xây dựng các tính năng xếp ca, tính lương, kho và báo cáo trong Nx monorepo: React Router SPA (Tailwind, shadcn/ui) gọi tới các Hono BFF riêng cho từng sản phẩm trên AWS Lambda sau một API gateway chung, dùng Drizzle ORM và Zod contract dùng chung.
  - Xây dựng tính năng trích xuất hóa đơn và phiếu nhập hàng: PaddleOCR trên ONNX Runtime trong Lambda dạng container, xử lý bất đồng bộ qua job record và worker tự gọi lại, cho phép chủ quán duyệt và sửa các dòng bị đánh dấu về số tiền.
  - Xây dựng thông báo theo hướng event-driven: sự kiện được publish lên SNS và gửi đi qua các worker kênh email (SES) và Zalo, cùng các job nhắc nhở định kỳ hằng tuần.
  - Ship tính năng tự điền nháp lịch xếp ca (đề xuất được cắt theo lịch rảnh của nhân viên), bảng lương tháng với chi phí ngày của nhân viên hưởng lương cố định, quy cách đóng gói hàng hóa với kiểm kho nhiều đơn vị, và luồng import hàng hóa 4 bước có mapping cột; bản địa hóa ứng dụng và giao diện đăng nhập Clerk bằng i18next.
]

#resume-entry(
  title: "Lập trình viên Fullstack — Nền tảng Hồ sơ Bồi thường và Giám định Y khoa",
  location: "Evolit Labs",
  date: "05/2026 - 10/2026",
  description: "Dự án cho khách hàng · hơn 100 nhân viên vận hành sử dụng",
)

#resume-item[
  - Đồng bộ Zoho CRM và WorkDrive vào bản mirror hơn 32.000 hồ sơ trên PostgreSQL qua webhook có xác thực, backfill định kỳ và SQS worker, kèm audit log trên DynamoDB và runbook đối soát.
  - Thay một tiến trình quét chạy khoảng 6 giờ mỗi đêm bằng tính năng xuất danh mục file lấy trực tiếp từ bản mirror.
  - Xây dựng trang quản trị vận hành (bảng hồ sơ, màn hình tài liệu, biểu đồ tổng quan hợp đồng) bằng React Router và Hono BFF, với VPC và RDS được dựng qua các Terraform module tái sử dụng.
  - Tích hợp nhà cung cấp hồ sơ y tế bên ngoài: webhook nhận về, lưu hồ sơ vào WorkDrive theo cơ chế idempotent, và ghi trạng thái ngược về CRM.
  - Chuyển back office từ Next.js/tRPC sang Hono API và React Router SPA, xác thực Cognito, triển khai bằng CDK.
  - Xây dựng dashboard phân tích các ca giám định (Recharts, TTL cache, partial index) và engine xác định giá tính phí, có fixture test và audit log trong transaction.
]

#resume-entry(
  title: "Lập trình viên Fullstack — Agentic SDLC Dashboard",
  location: "Evolit Labs",
  date: "10/2026",
  description: "Công cụ nội bộ vận hành vòng đời phát triển phần mềm bằng AI agent",
)

#resume-item[
  - Xây dựng terminal trên trình duyệt cho các phiên Claude Code (xterm.js, node-pty qua WebSocket) có ghi lại phiên và khôi phục sau khi khởi động lại, chia pane dạng dock, và quản lý git worktree với project target và stacked worktree.
]

#resume-entry(
  title: "Frontend Lead — Sapo GO",
  location: "Công ty Cổ phần Công nghệ Sapo",
  date: "12/2025 - 05/2026",
  description: "30.000+ cửa hàng mỗi năm · 10.000+ cửa hàng mỗi ngày · 5.000+ lượt truy cập đồng thời",
)

#resume-item[
  - Dẫn dắt frontend của Sapo GO, phụ trách review sản phẩm về chất lượng và trải nghiệm người dùng.
  - Chịu trách nhiệm giữ cho web mượt mà với hơn 10.000 cửa hàng mỗi ngày và 5.000 lượt truy cập đồng thời.
]

#resume-entry(
  title: "Lập trình viên Fullstack — Sapo Marketplace",
  location: "Công ty Cổ phần Công nghệ Sapo",
  date: "02/2026 - 05/2026",
)

#resume-item[
  - Phát triển tính năng Kênh Marketplace giúp người bán trên Shopee, TikTok Shop và Lazada quản lý đơn hàng và đồng bộ dữ liệu sản phẩm từ một nền tảng duy nhất.
  - Xây dựng tiện ích mở rộng trình duyệt cho TikTok Seller để thu thập số điện thoại khách hàng phục vụ các chiến dịch marketing có mục tiêu.
]

#resume-entry(
  title: "Lập trình viên Fullstack — Sapo GO",
  location: "Công ty Cổ phần Công nghệ Sapo",
  date: "10/2021 - 11/2025",
)

#resume-item[
  - Dẫn dắt migration frontend từ đầu đến cuối: Node 14 → 18, React 16 → 18 (cải thiện hiệu suất build 40%, đưa dự án về đúng phiên bản LTS hiện tại).
  - Xây dựng tính năng Kênh Mạng Xã Hội cho người bán trên Facebook, Instagram và Zalo — bao gồm chat trực tiếp, đồng bộ tồn kho, kịch bản nhắn tin tự động và bảng điều khiển phân tích (Kafka + WebSocket để cập nhật thời gian thực).
  - Phát triển và duy trì các API backend bằng Java Spring Boot; quản lý frontend bằng ReactJS và Redux state.
  - Tích hợp Sentry để giám sát lỗi thời gian thực và theo dõi hiệu suất — giúp xác định nguyên nhân gốc nhanh hơn và rút ngắn thời gian xử lý bug.
]

#resume-entry(
  title: "Lập trình viên Frontend — Sapo Social Mobile",
  location: "Công ty Cổ phần Công nghệ Sapo",
  date: "01/2025 - 06/2025",
)

#resume-item[
  - Xây dựng giao diện ứng dụng di động bằng React Native và tích hợp REST API cho Sapo Social Channel, phục vụ hàng nghìn người bán trên mạng xã hội vận hành ngay trên thiết bị di động.
]

#block(breakable: false)[
#resume-entry(
  title: "Lập trình viên Frontend — Facebook Shopping",
  location: "Công ty Cổ phần Công nghệ Sapo",
  date: "10/2024 - 02/2025",
)

#resume-item[
  - Phát triển giao diện Facebook Catalog và Facebook Live Shopping bằng TypeScript, được tích hợp vào hệ sinh thái nền tảng Sapo.
]
]

#block(breakable: false)[
#resume-entry(
  title: "Lập trình viên Độc lập — Công cụ Mod Game (Plants vs. Zombies Heroes)",
  location: "Tự kinh doanh",
  date: "2017 - 2019",
)

#resume-item[
  - Tự học reverse engineering để phân tích cách một game online đang vận hành lưu trữ và xử lý dữ liệu.
  - Xây dựng và bán phần mềm mod chỉnh sửa trực tiếp dữ liệu trong game đang chạy cho hàng trăm khách hàng trên khắp thế giới.
]
]

= Dự Án

#resume-entry(
  title: "Portfolio Cá nhân và Ứng dụng Ví",
  location: "Dự án cá nhân",
  date: "03/2026 - Nay",
)

#resume-item[
  - Xây dựng và vận hành một nền tảng cá nhân trong một Nx monorepo với workflow có AI hỗ trợ (Claude Code): trang portfolio này, ứng dụng ví và một game bracket âm nhạc.
  - Chuyển backend từ Spring Boot sang Hono API trên AWS Lambda với libSQL (Turso) và Drizzle ORM; các ứng dụng React/TypeScript được phục vụ từ S3 và CloudFront, hạ tầng quản lý bằng Terraform.
  - Ứng dụng ví: chuyển tiền dạng atomic, trả nợ và dự báo số dư theo ngày.
  - Hơn 640 test tự động; GitHub Actions deploy lên AWS không cần lưu khóa (OIDC).
]

#resume-entry(
  title: "Hệ thống Đặt lịch Bệnh viện (Đồ án Tốt nghiệp)",
  location: "Đại học Bách Khoa Hà Nội",
  date: "2022 - 2023",
)

#resume-item[
  - Hệ thống đặt lịch và thông tin y tế toàn diện cho khách hàng và quản trị viên.
  - Triển khai cân bằng tải bằng nginx cho môi trường production.
  - Công nghệ: ReactJS, NodeJS, Python, MongoDB, nginx.
]

= Kỹ Năng

#resume-skill-grid(
  categories-with-values: (
    "Ngôn ngữ lập trình": ("TypeScript", "Java", "JavaScript", "Python", "SQL"),
    "Frontend": ("ReactJS", "React Router", "Next.js", "Tailwind CSS", "shadcn/ui", "TanStack Query", "Redux", "React Native", "i18next"),
    "Backend": ("Hono (Zod", "OpenAPI)", "Spring Boot", "NodeJS", "REST APIs", "WebSocket"),
    "Cơ sở dữ liệu": ("PostgreSQL (row-level security)", "Neon", "Drizzle ORM", "DynamoDB", "MySQL", "MongoDB"),
    "Cloud": ("AWS Lambda", "API Gateway", "CloudFront", "S3", "SQS", "SNS", "SES", "RDS", "Cognito", "Secrets Manager"),
    "DevOps": ("Terraform", "AWS CDK", "Docker", "GitHub Actions", "Nx monorepo", "pnpm", "nginx"),
    "Xác thực": ("Auth0", "Clerk", "AWS Cognito"),
    "Hệ thống nhắn tin": ("Kafka", "RabbitMQ", "AWS SQS/SNS"),
    "Testing": ("Vitest", "Playwright", "React Testing Library", "PGlite"),
    "Tích hợp": ("Stripe (Connect, webhook)", "Resend", "Zoho CRM", "Zoho WorkDrive", "Zalo", "PaddleOCR (ONNX Runtime)"),
    "Công cụ AI": ("Claude Code (skills", "hooks", "MCP)", "Cursor", "OpenSpec spec-driven development"),
  ),
)

= Học Vấn

#resume-entry(
  title: "Đại học Bách Khoa Hà Nội",
  location: "Hà Nội",
  date: "2018 - 2023",
  description: "Chương trình Global ICT — Kĩ sư Kỹ thuật Công nghệ Thông tin",
)

#resume-item[
  - Chương trình tập trung vào làm việc bằng tiếng Anh và kỹ năng kỹ thuật toàn cầu.
]

= Chứng Chỉ

#resume-entry(
  title: "TOEIC Listening & Reading — Điểm: 930",
  location: "",
  date: "02/2023",
)
