#import "@preview/modern-cv:0.9.0": *

#show: resume.with(
  author: (
    firstname: "Nguyen The",
    lastname: "Chinh",
    email: "chinhthee@gmail.com",
    homepage: "https://portfolio.chinhnt.xyz",
    phone: "0566113369",
    github: "chinhnt113",
    address: "Hanoi",
    positions: (
      "Fullstack Developer",
    ),
  ),
  keywords: ("Engineer", "Architect"),
  description: "Chinh complete resume",
  profile-picture: image("profile_ava_1_1.png"),
  date: datetime.today().display(),
  language: "en",
  colored-headers: true,
  show-footer: false,
  show-address-icon: true,
  paper-size: "us-letter",
  font: ("Roboto", "Source Sans 3", "DejaVu Sans"),
)

= About Me

#resume-item[
  Fullstack developer with 4+ years of experience building scalable web applications. Works across Java Spring Boot and TypeScript (Hono, Node.js) on the backend and React/TypeScript on the frontend. Since 2026 builds serverless products on AWS (Lambda, SQS, SNS, RDS) with infrastructure as code (Terraform, AWS CDK) for Australian and international clients. Experienced with messaging systems (Kafka, RabbitMQ, SQS/SNS) and real-time communication (WebSocket). Works daily in a spec-driven, AI-assisted workflow with Claude Code and OpenSpec.
]

= Experience

#resume-entry(
  title: "Fullstack Developer — Verified, Claimant Verification Platform",
  location: "Evolit Labs",
  date: "Oct 2026 - Present",
  description: "Client project for a US claims firm · main developer, ~90% of commits",
)

#resume-item[
  - Turned a browser-only prototype into a multi-tenant product where marketing firms submit claimant cases and staff verify them stage by stage before issuing a certificate.
  - Built the Hono API on AWS Lambda with PostgreSQL and Drizzle migrations: organisation scoping enforced by row-level security, append-only audit trail, one permission policy over all routes, optimistic concurrency, and an OpenAPI document that generates the web app's typed client.
  - Built the case workflow: a shared verification library with questionnaires defined as data, stage complete/reopen/review/disqualify, tickets, corrections and correspondence, outreach checks, and server-issued branded certificates.
  - Built document storage on an encrypted, versioned S3 bucket: signed uploads, version replace and remove, audited five-minute view links, and a content security policy for the document origin.
  - Provisioned dev and prd with layered Terraform: VPC with isolated subnets, PostgreSQL 18 on RDS, Lambda, and the React Router SPA on CloudFront. Managed Auth0 in Terraform with a post-login action for roles and email MFA, branded Universal Login, a custom domain, session policy, and a user directory over the Management API.
  - Moved legacy styles to Tailwind design tokens and shared UI primitives, covered by a Playwright screenshot suite.
]

#resume-entry(
  title: "Fullstack Developer — F&B OS",
  location: "Evolit Labs",
  date: "Jun 2026 - Oct 2026",
  description: "Multi-product SaaS for food & beverage venues",
)

#resume-item[
  - Built roster, payroll, inventory and reports features in an Nx monorepo: React Router SPA (Tailwind, shadcn/ui) talking to per-product Hono BFFs on AWS Lambda behind a shared API gateway, Drizzle ORM and shared Zod contracts.
  - Built receipt and goods-received extraction: PaddleOCR on ONNX Runtime in a containerised Lambda, processed asynchronously through a job record and a self-invoking worker, with owner review and override of money-flagged lines.
  - Built event-driven notifications: dispatch published to SNS and delivered by email (SES) and Zalo channel workers, plus scheduled weekly reminder jobs.
  - Shipped roster smart draft-fill (proposals trimmed to staff availability), monthly payroll with salaried daily cost, item packaging with mixed-unit stock counts, and a mapped 4-step item import; localized the app and Clerk auth UI with i18next.
]

#resume-entry(
  title: "Fullstack Developer — Legal Claims Operations Platform",
  location: "Evolit Labs",
  date: "Jun 2026 - Oct 2026",
  description: "Client project for a US claims firm",
)

#resume-item[
  - Synced Zoho CRM and WorkDrive into a PostgreSQL claim mirror through verified webhooks, scheduled backfills and SQS workers; added a DynamoDB audit-log store and reconcile runbooks.
  - Built the operations admin web (claims table, documents screen, contract overview charts) on React Router and a Hono BFF, with VPC and RDS provisioned through reusable Terraform modules.
  - Integrated an external medical-records provider: inbound webhook on a custom domain, idempotent record filing to WorkDrive, and status writeback to the CRM.
  - Replatformed the back office from Next.js/tRPC to a Hono API and React Router SPA with Cognito auth, deployed with AWS CDK.
]

#resume-entry(
  title: "Fullstack Developer — Medical-Legal Assessment Platform",
  location: "Evolit Labs",
  date: "May 2026 - Jun 2026",
  description: "Client project, Next.js portals and back office",
)

#resume-item[
  - Built an assessments analytics dashboard (Recharts) backed by a metrics service with TTL cache and partial indexes.
  - Designed the pricing schema and a charge-price resolution engine with fixture tests and a transactional audit log; moved DataTable and Table primitives into a shared UI library.
]

#resume-entry(
  title: "Fullstack Developer — Agentic SDLC Dashboard",
  location: "Evolit Labs",
  date: "Oct 2026",
  description: "Internal tool that runs the development lifecycle with AI agents",
)

#resume-item[
  - Built browser terminals for Claude Code sessions (xterm.js, node-pty over WebSocket) that record sessions and resume them after a restart, split dock panes, and git worktree management with project targets and stacked worktrees.
]

#resume-entry(
  title: "Fullstack Developer — Sapo GO",
  location: "Sapo Technology JSC",
  date: "Jul 2022 - May 2026",
)

#resume-item[
  - Led end-to-end frontend migration: Node 14 → 18, React 16 → 18 (improved build performance by 40%, aligned project with current LTS).
  - Built Social Channel feature for Facebook, Instagram, and Zalo sellers — includes live chat, inventory sync, automated messaging scripts, and analytics dashboard (Kafka + WebSocket for real-time updates).
  - Developed and maintained backend APIs with Java Spring Boot; managed frontend with ReactJS and Redux state.
  - Integrated Sentry for real-time error monitoring and performance tracking — enabling faster root cause identification and reducing time spent on bug resolution.
]

#resume-entry(
  title: "Fullstack Developer — Sapo Marketplace",
  location: "Sapo Technology JSC",
  date: "Feb 2026 - May 2026",
)

#resume-item[
  - Developed Marketplace Channel feature enabling Shopee, TikTok Shop, and Lazada sellers to manage orders and sync product data from a single platform.
  - Built browser extension for TikTok Seller to crawl and enrich customer phone numbers for targeted marketing campaigns.
]

#resume-entry(
  title: "Frontend Developer — Sapo Social Mobile",
  location: "Sapo Technology JSC",
  date: "Jan 2025 - Jun 2025",
)

#resume-item[
  - Built mobile app interface with React Native and integrated REST APIs for Sapo Social Channel, serving thousands of social sellers on the go.
]

#resume-entry(
  title: "Frontend Developer — Facebook Shopping",
  location: "Sapo Technology JSC",
  date: "Oct 2024 - Feb 2025",
)

#resume-item[
  - Developed Facebook Catalog and Facebook Live Shopping interfaces with TypeScript, integrated into the Sapo platform ecosystem.
]

= Projects

#resume-entry(
  title: "Personal Portfolio",
  location: "Personal Project",
  date: "Mar 2026 - Present",
)

#resume-item[
  - Built and shipped a production-ready portfolio using AI-augmented workflow — BMAD agent orchestration + Claude Code throughout the SDLC (spec, implementation, tests, CI/CD).
  - Backend: Spring Boot (GCP Cloud Run) + Frontend: React/TypeScript (Vercel); WebSocket for real-time UI; PostgreSQL for persistence.
  - 222 passing tests; CI/CD pipeline live on day 13.
]

#resume-entry(
  title: "Hospital Booking System (Graduation Thesis)",
  location: "HUST",
  date: "2022 - 2023",
)

#resume-item[
  - Full-stack booking and healthcare info system for clients and admins.
  - Implemented load-balancing with nginx for production deployment.
  - Stack: ReactJS, NodeJS, Python, MongoDB, nginx.
]

= Skills

#resume-skill-grid(
  categories-with-values: (
    "Languages": ("TypeScript", "Java", "JavaScript", "Python", "SQL"),
    "Frontend": ("ReactJS", "React Router", "Next.js", "Tailwind CSS", "shadcn/ui", "TanStack Query", "Redux", "React Native", "i18next"),
    "Backend": ("Hono (Zod", "OpenAPI)", "Spring Boot", "NodeJS", "REST APIs", "WebSocket"),
    "Database": ("PostgreSQL (row-level security)", "Drizzle ORM", "DynamoDB", "MySQL", "MongoDB"),
    "Cloud": ("AWS Lambda", "API Gateway", "CloudFront", "S3", "SQS", "SNS", "SES", "RDS", "Cognito", "Secrets Manager"),
    "DevOps": ("Terraform", "AWS CDK", "Docker", "GitHub Actions", "Nx monorepo", "pnpm", "nginx"),
    "Auth": ("Auth0", "Clerk", "AWS Cognito"),
    "Messaging": ("Kafka", "RabbitMQ", "AWS SQS/SNS"),
    "Testing": ("Vitest", "Playwright", "React Testing Library", "PGlite"),
    "Integrations": ("Zoho CRM", "Zoho WorkDrive", "Zalo", "PaddleOCR (ONNX Runtime)"),
    "AI Tools": ("Claude Code (skills", "hooks", "MCP)", "Cursor", "OpenSpec spec-driven development"),
  ),
)

= Education

#resume-entry(
  title: "Hanoi University of Science and Technology",
  location: "Hanoi",
  date: "2018 - 2023",
  description: "Global ICT Program — Bachelor of Engineering in Information Technology",
)

#resume-item[
  - Program focuses on English communication and global engineering skills.
]

= Certificates

#resume-entry(
  title: "TOEIC Listening & Reading — Score: 930",
  location: "",
  date: "Feb 2023",
)
