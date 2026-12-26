work <- tibble::tribble(
  ~company, ~role, ~location, ~dates, ~details,

  "Industrial University of Santander (ICT Division)",
  "Software Developer (formerly Systems Assistant)",
  "Bucaramanga, Colombia",
  "January 2022 - Present",

  list(
    "Promoted from Systems Assistant to Software Developer, taking responsibility for the design, development, and maintenance of institutional software.",
    "Designed database models and developed REST APIs using Spring Boot for the SIVIE and Financial Management systems, including paginated endpoints capable of serving more than 10,000 records in under five seconds.",
    "Applied the Single Responsibility Principle and reusable utilities to reduce code duplication while implementing backend validations independent from frontend validation logic.",
    "Developed Angular applications for the Student Payments department, processing and validating information for more than 5,000 students with zero support incidents despite frequent business requirement changes.",
    "Designed and published reusable Angular components and shared services in the university's internal component library, available to every frontend at the institution, leveraging modern Angular features such as Signals and Router Resolvers.",
    "Investigated and resolved production incidents through root cause analysis, bug fixes, and controlled deployments to ensure system reliability and operational continuity.",
    "Built the budget reservation approval flow of the Financial system end to end (Oracle PL/SQL, Spring Boot and Angular): role-based inboxes configured from the database where each reviewer receives the requests, and a review screen to approve, return or reject each contract. In the backend, a state machine computes the final action per role and rejects inconsistent requests, with state changes in a single transaction; both roles reuse the same query, endpoint and screen, and the configuration ships through idempotent scripts."
  )
)

skills <- tibble::tribble(
  ~area, ~skills,
  "Languages", "Spanish (Native), English (Advanced).",
  "Programming Languages", "Java, TypeScript, JavaScript, Python, Rust, Bash.",
  "Operating Systems", "Linux (Arch, Debian, Ubuntu), Windows.",
  "Containers", "Docker, Docker Compose.",
  "Databases", "PostgreSQL, MySQL, Oracle Database (PL/SQL), MongoDB.",
  "DevOps", "GitHub Actions, GitLab CI/CD, Tailscale, Cloudflare Tunnel.",
  "Observability", "Prometheus, Grafana, Loki.",
  "Java Frameworks", "Spring Boot, Spring AI, Flyway.",
  "TypeScript Frameworks", "Angular, Nx, Bun.",
  "AI / LLM", "Model Context Protocol (MCP), Ollama (local models), Gemini and OpenAI APIs.",
  "Testing", "Playwright, Testcontainers, Bun test.",
  "Other", "Git, LaTeX, REST APIs."
)

education <- tibble::tribble(
  ~uni, ~degree, ~location, ~dates, ~details,

  "Industrial University of Santander",
  "Bachelor of Science in Systems Engineering",
  "Bucaramanga, Colombia",
  "February 2019 - June 2024",

  list(
    "Final thesis focused on designing and implementing an observability architecture for backend applications, integrating metrics, monitoring, and load balancing to improve the availability and performance of distributed systems."
  )
)

projects <- tibble::tribble(
  ~name, ~url, ~year, ~details,

  "TeamFlow",
  "https://teamflow.amuryllis.com",
  "2026",
  list(
    "Project and sprint management app, live and open for sign-up: Kanban board with drag and drop, backlog, sprints that keep their report when closed, and workspaces with members; first satellite project of Mephisto Hub.",
    "MCP server built with Spring AI that lets AI assistants read, edit, move and report on stories; anything an assistant creates stays a proposal until a person accepts it.",
    "Live boards: changes by other users appear without reloading, with a history of who changed what and undo; saving replaces only the edited fields, so nobody overwrites someone else's change.",
    "Versioned API (/api/v1) with personal tokens, per-account and per-IP limits and OpenAPI docs; Spring Boot (Java 21) backend with PostgreSQL, Flyway and Testcontainers tests, and an Angular frontend with Playwright browser tests."
  ),

  "Mephisto Hub",
  "https://github.com/MacheroKiller/mephisto-hub",
  "2026",
  list(
    "Personal portfolio built as an ecosystem of independent applications, with a central Hub acting as a registry and entry point to each satellite project (the first one, TeamFlow).",
    "Nx monorepo with Angular (standalone, signals, zoneless) and a design base shared between the Hub and TeamFlow; the Hub presents each section as a full screen with lazy routes, transitions and a light/dark theme.",
    "Independent Spring Boot (Java 21) backends with PostgreSQL, Flyway migrations and JWT authentication, each with its own deployment pipeline.",
    "Self-managed infrastructure on a personal server (Raspberry Pi 5): linux/arm64 images built in GitHub Actions and deployed over Tailscale, public access through Cloudflare Tunnel with no open ports, published ports bound to localhost only, observability with Prometheus/Grafana/Loki, and daily PostgreSQL backups with tested restores."
  ),

  "stark-bot",
  "https://github.com/MacheroKiller/stark-bot",
  "2026",
  list(
    "WhatsApp bot built with Baileys and Bun, using the native MongoDB driver and an extensible command architecture.",
    "Tiered access control: owners defined only through an environment variable, administrators synced in real time, new groups gated behind owner approval, and per-group and global command configuration.",
    "Weekly LLM-generated group summaries with swappable providers (Gemini, OpenAI or OpenAI-compatible APIs), storing messages only for opted-in groups and expiring them after 14 days.",
    "Containerized with Docker and deployed 24/7 on Railway, with GitHub Actions CI (strict type checking, ESLint, Prettier and 442 tests on Bun's test runner) on every push and pull request to main."
  ),

  "Shiori",
  "https://github.com/MacheroKiller/shiori",
  "2026",
  list(
    "Asynchronous Rust service (Tokio) that tracks new anime releases and notifies through Telegram only those not reported before; a learning project in development.",
    "PostgreSQL persistence with SQLx and a database-backed notification queue processed by a worker that retries on rate limits and network errors.",
    "Startup split into configuration, dependency injection and a runner that orchestrates the concurrent synchronization and notification loops."
  ),

  "sprint-reporter",
  "https://github.com/MacheroKiller/sprint-reporter",
  "2026",
  list(
    "Python CLI that connects to the Taiga API and synthesizes the user stories of a range of sprints into a progress report, using a local language model through Ollama by default (Gemini as an optional provider).",
    "Designed a pipeline with no dependency on paid cloud APIs, cleaning story content to optimize the context sent to the model."
  )
)
