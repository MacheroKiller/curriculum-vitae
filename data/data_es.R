work <- tibble::tribble(
  ~company, ~role, ~location, ~dates, ~details,

  "Universidad Industrial de Santander",
  "Desarrollador de Software (anteriormente Auxiliar de Sistemas)",
  "Bucaramanga, Colombia",
  "Enero 2022 - Presente",
  list(
    "Promoción de Auxiliar de Sistemas a Desarrollador de Software, asumiendo responsabilidades en el diseño, desarrollo y mantenimiento de software institucional.",
    "Diseño de modelos de base de datos y desarrollo de APIs REST con Spring Boot para los sistemas SIVIE y Financiero, incluyendo endpoints paginados capaces de servir más de 10.000 registros en menos de 5 segundos.",
    "Aplicación de principios de responsabilidad única y utilidades reutilizables para reducir duplicación de código, junto con validaciones en backend independientes de las validaciones del frontend.",
    "Desarrollo de interfaces en Angular para el área de Recaudos, procesando y validando información de más de 5.000 estudiantes, sin incidencias reportadas en soporte pese a los cambios recurrentes de requerimientos.",
    "Diseño y publicación de componentes y servicios transversales en una librería interna de la universidad, disponible para todos los frontends de la institución, adoptando funcionalidades modernas de Angular (Signals, resolvers de router) en su implementación.",
    "Atención y resolución de incidencias mediante análisis de causa raíz, corrección de errores y despliegue de soluciones para garantizar la continuidad operativa de los sistemas."
  )
)

skills <- tibble::tribble(
  ~area, ~skills,
  "Idiomas", "Español (nativo), Inglés (avanzado).",
  "Lenguajes de programación", "C++, Python, Rust, Java, Bash, TypeScript, JavaScript.",
  "Sistemas operativos", "Windows, Linux (Debian, Ubuntu, Arch Linux).",
  "Contenedores", "Docker.",
  "Bases de datos", "PostgreSQL, MySQL, Oracle.",
  "DevOps", "GitHub Actions, GitLab CI/CD.",
  "Nube", "Amazon Web Services (AWS).",
  "Frameworks de Java", "Spring Boot.",
  "Frameworks de TypeScript", "Angular, Next.js.",
  "Otros", "Git, LaTeX, REST APIs, Sockets."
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

  "Mephisto Hub",
  "https://github.com/MacheroKiller/mephisto-hub",
  "2026",
  list(
    "Portafolio personal construido como un ecosistema de aplicaciones independientes, con un Hub central que actúa como registro y punto de entrada hacia cada proyecto satélite.",
    "Monorepo en Nx con Angular en el frontend, consumiendo una librería interna de diseño compartida entre el Hub y sus proyectos satélite.",
    "Infraestructura autogestionada en un servidor propio (Raspberry Pi 5), con despliegue vía Cloudflare Tunnel, CI/CD en GitHub Actions y observabilidad con Prometheus/Grafana/Loki."
  ),

  "stark-bot",
  "https://github.com/MacheroKiller/stark-bot",
  "2026",
  list(
    "Bot de WhatsApp construido con Baileys y Bun, con persistencia en MongoDB (driver nativo) y sistema de comandos extensible.",
    "Gestión de roles de administrador sincronizada en tiempo real, con control de acceso centralizado sobre comandos sensibles.",
    "Contenerizado con Docker y desplegado en producción 24/7 en Railway, con pipeline de CI en GitHub Actions (type-checking estricto y suite de tests) en cada push."
  ),

  "sprint-reporter",
  "https://github.com/MacheroKiller/sprint-reporter",
  "2026",
  list(
    "CLI en Python que se conecta a la API de Taiga y sintetiza historias de usuario de un sprint en un reporte de avance, usando un modelo de lenguaje corriendo localmente vía Ollama.",
    "Diseño de pipeline sin dependencia de APIs de pago en la nube, con limpieza de contenido para optimizar el contexto enviado al modelo."
  )
)
