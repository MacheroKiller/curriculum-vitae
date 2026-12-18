work <- tibble::tribble(
  ~company, ~role, ~location, ~dates, ~details,

  "Industrial University of Santander",
  "Software Developer (formerly Systems Assistant)",
  "Bucaramanga, Colombia",
  "January 2022 - Present",

  list(
    "Promoted from Systems Assistant to Software Developer, taking responsibility for the design, development, and maintenance of institutional software.",
    "Designed database models and developed REST APIs using Spring Boot for the SIVIE and Financial Management systems, including paginated endpoints capable of serving more than 10,000 records in under five seconds.",
    "Applied the Single Responsibility Principle and reusable utilities to reduce code duplication while implementing backend validations independent from frontend validation logic.",
    "Developed Angular applications for the Student Payments department, processing and validating information for more than 5,000 students with zero support incidents despite frequent business requirement changes.",
    "Designed and published reusable Angular components and shared services in the university's internal component library, leveraging modern Angular features such as Signals and Router Resolvers.",
    "Investigated and resolved production incidents through root cause analysis, bug fixes, and controlled deployments to ensure system reliability and operational continuity."
  )
)

skills <- tibble::tribble(
  ~area, ~skills,
  "Languages", "Spanish (Native), English (Advanced).",
  "Programming Languages", "Java, TypeScript, JavaScript, Python, Bash, Rust, C++.",
  "Operating Systems", "Linux (Arch, Debian, Ubuntu), Windows.",
  "Containers", "Docker.",
  "Databases", "PostgreSQL, MySQL, SQLite, Oracle Database.",
  "DevOps", "GitHub Actions, GitLab CI/CD.",
  "Cloud", "Amazon Web Services (AWS), Oracle Cloud Infrastructure (OCI).",
  "Java Frameworks", "Spring Boot.",
  "TypeScript Frameworks", "Angular, Next.js.",
  "Other", "Git, LaTeX, REST APIs, Sockets."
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

  "Mephisto Hub",
  "https://github.com/MacheroKiller/mephisto-hub",
  "2026",
  list(
    "Personal portfolio built as an ecosystem of independent applications, with a central Hub acting as a registry and entry point to each satellite project.",
    "Nx monorepo with Angular on the frontend, consuming an internal design system library shared between the Hub and its satellite projects.",
    "Self-managed infrastructure on a personal server (Raspberry Pi 5), deployed via Cloudflare Tunnel, with CI/CD in GitHub Actions and observability through Prometheus/Grafana/Loki."
  ),

  "stark-bot",
  "https://github.com/MacheroKiller/stark-bot",
  "2026",

  list(
    "WhatsApp bot built with Baileys and Bun, using the native MongoDB driver and an extensible command architecture.",
    "Implemented real-time administrator role synchronization with centralized access control for privileged commands.",
    "Containerized with Docker and deployed to Railway for 24/7 production availability, using GitHub Actions for continuous integration with strict type checking and automated test execution."
  ),

  "sprint-reporter",
  "https://github.com/MacheroKiller/sprint-reporter",
  "2026",

  list(
    "Python-based CLI that connects to the Taiga API and generates sprint progress reports using locally hosted large language models through Ollama.",
    "Designed an AI pipeline independent of paid cloud APIs, including content preprocessing and context optimization for improved LLM performance."
  )
)
