work <- tibble::tribble(
  ~company, ~role, ~location, ~dates, ~details,

  "Universidad Industrial de Santander (División de TIC)",
  "Desarrollador de Software (anteriormente Auxiliar de Sistemas)",
  "Bucaramanga, Colombia",
  "Enero 2022 - Presente",
  list(
    "Promoción de Auxiliar de Sistemas a Desarrollador de Software, asumiendo responsabilidades en el diseño, desarrollo y mantenimiento de software institucional.",
    "Diseño de modelos de base de datos y desarrollo de APIs REST con Spring Boot para los sistemas SIVIE y Financiero, incluyendo endpoints paginados capaces de servir más de 10.000 registros en menos de 5 segundos.",
    "Aplicación de principios de responsabilidad única y utilidades reutilizables para reducir duplicación de código, junto con validaciones en backend independientes de las validaciones del frontend.",
    "Desarrollo de interfaces en Angular para el área de Recaudos, procesando y validando información de más de 5.000 estudiantes, sin incidencias reportadas en soporte pese a los cambios recurrentes de requerimientos.",
    "Diseño y publicación de componentes y servicios transversales en una librería interna de la universidad, disponible para todos los frontends de la institución, adoptando funcionalidades modernas de Angular (Signals, resolvers de router) en su implementación.",
    "Atención y resolución de incidencias mediante análisis de causa raíz, corrección de errores y despliegue de soluciones para garantizar la continuidad operativa de los sistemas.",
    "Desarrollo de extremo a extremo (Oracle PL/SQL, Spring Boot y Angular) del flujo de aprobación de reservas presupuestales del sistema Financiero: bandejas por rol configuradas desde base de datos, donde cada responsable recibe las solicitudes, y una pantalla de revisión para aprobar, devolver o rechazar cada contrato. En el backend, una máquina de estados calcula la acción final por rol y rechaza peticiones inconsistentes, con cambios de estado en una sola transacción; ambos roles reutilizan la misma consulta, endpoint y pantalla, y la configuración se despliega con scripts idempotentes."
  )
)

skills <- tibble::tribble(
  ~area, ~skills,
  "Idiomas", "Español (nativo), Inglés (avanzado).",
  "Lenguajes de programación", "Java, TypeScript, JavaScript, Python, Rust, Bash.",
  "Sistemas operativos", "Linux (Arch, Debian, Ubuntu), Windows.",
  "Contenedores", "Docker, Docker Compose.",
  "Bases de datos", "PostgreSQL, MySQL, Oracle (PL/SQL), MongoDB.",
  "DevOps", "GitHub Actions, GitLab CI/CD, Tailscale, Cloudflare Tunnel.",
  "Observabilidad", "Prometheus, Grafana, Loki.",
  "Frameworks de Java", "Spring Boot, Spring AI, Flyway.",
  "Frameworks de TypeScript", "Angular, Nx, Bun.",
  "IA / LLM", "Model Context Protocol (MCP), Ollama (modelos locales), APIs de Gemini y OpenAI.",
  "Pruebas", "Playwright, Testcontainers, Bun test.",
  "Otros", "Git, LaTeX, APIs REST."
)

education <- tibble::tribble(
  ~uni, ~degree, ~location, ~dates, ~details,

  "Universidad Industrial de Santander",
  "Ingeniería de Sistemas",
  "Bucaramanga, Colombia",
  "Febrero 2019 - Junio 2024",
  list(
    "Trabajo de grado enfocado en el diseño e implementación de una arquitectura de observabilidad para aplicaciones backend, integrando métricas, monitoreo y balanceo de carga para mejorar la disponibilidad y el rendimiento de sistemas distribuidos."
  )
)

projects <- tibble::tribble(
  ~name, ~url, ~year, ~details,

  "TeamFlow",
  "https://teamflow.amuryllis.com",
  "2026",
  list(
    "Gestor de proyectos y sprints publicado y abierto al registro: tablero Kanban con arrastrar y soltar, backlog, sprints con reporte al cerrarlos y espacios de trabajo con miembros; primer proyecto satélite de Mephisto Hub.",
    "Servidor MCP con Spring AI para que asistentes de IA lean, editen, muevan y reporten historias; lo que crea un asistente queda como propuesta hasta que una persona la acepta.",
    "Tableros en vivo: los cambios de otros usuarios aparecen sin recargar, con historial de quién cambió qué y opción de deshacer; al guardar solo se reemplazan los campos editados, sin pisar cambios ajenos.",
    "API versionada (/api/v1) con tokens personales, límites por cuenta e IP y documentación OpenAPI; backend en Spring Boot (Java 21) con PostgreSQL, Flyway y pruebas con Testcontainers, y frontend en Angular con pruebas de navegador en Playwright."
  ),

  "Mephisto Hub",
  "https://github.com/MacheroKiller/mephisto-hub",
  "2026",
  list(
    "Portafolio personal construido como un ecosistema de aplicaciones independientes, con un Hub central que actúa como registro y punto de entrada hacia cada proyecto satélite (el primero, TeamFlow).",
    "Monorepo en Nx con Angular (standalone, signals, zoneless) y una base de diseño compartida entre el Hub y TeamFlow; el Hub presenta cada sección como una pantalla completa con rutas diferidas, transiciones y tema claro/oscuro.",
    "Backends independientes en Spring Boot (Java 21) con PostgreSQL, migraciones con Flyway y autenticación JWT, cada uno con su propio pipeline de despliegue.",
    "Infraestructura autogestionada en un servidor propio (Raspberry Pi 5): imágenes linux/arm64 construidas en GitHub Actions y desplegadas vía Tailscale, acceso público por Cloudflare Tunnel sin abrir puertos, puertos publicados solo en localhost, observabilidad con Prometheus/Grafana/Loki y backups diarios de PostgreSQL con restauración probada."
  ),

  "stark-bot",
  "https://github.com/MacheroKiller/stark-bot",
  "2026",
  list(
    "Bot de WhatsApp construido con Baileys y Bun, con persistencia en MongoDB (driver nativo) y sistema de comandos extensible.",
    "Control de acceso por niveles: propietarios definidos solo por variable de entorno, administradores sincronizados en tiempo real, grupos nuevos sujetos a aprobación y configuración de comandos por grupo y global.",
    "Resúmenes semanales por grupo generados con LLM, con proveedores intercambiables (Gemini, OpenAI o APIs compatibles) y mensajes guardados solo en grupos que lo activan, con expiración a los 14 días.",
    "Contenerizado con Docker y desplegado 24/7 en Railway, con CI en GitHub Actions (type-checking estricto, ESLint, Prettier y 442 tests con el runner de Bun) en cada push y pull request a main."
  ),

  "Shiori",
  "https://github.com/MacheroKiller/shiori",
  "2026",
  list(
    "Servicio asíncrono en Rust (Tokio) que rastrea nuevos lanzamientos de anime y notifica por Telegram solo los no reportados antes; proyecto de aprendizaje en desarrollo.",
    "Persistencia en PostgreSQL con SQLx y una cola de notificaciones en base de datos procesada por un worker con reintentos ante límites de tasa y errores de red.",
    "Arranque dividido en configuración, inyección de dependencias y un runner que orquesta los ciclos concurrentes de sincronización y notificación."
  ),

  "sprint-reporter",
  "https://github.com/MacheroKiller/sprint-reporter",
  "2026",
  list(
    "CLI en Python que se conecta a la API de Taiga y sintetiza las historias de usuario de un rango de sprints en un reporte de avance, usando por defecto un modelo de lenguaje local vía Ollama (Gemini como proveedor opcional).",
    "Diseño de pipeline sin dependencia de APIs de pago en la nube, con limpieza de contenido para optimizar el contexto enviado al modelo."
  )
)
