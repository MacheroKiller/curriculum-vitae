<div align="center">

# Curriculum Vitae

**Amin Esteban Barbosa Vargas** · Ingeniero de Sistemas / Software Engineer

Mi hoja de vida en **español** e **inglés**, generada desde datos con R Markdown y la plantilla [Awesome CV](https://github.com/posquit0/Awesome-CV).

![R](https://img.shields.io/badge/R-4.6-276DC3?logo=r&logoColor=white)
![R Markdown](https://img.shields.io/badge/R%20Markdown-vitae-75AADB?logo=rstudio&logoColor=white)
![LaTeX](https://img.shields.io/badge/LaTeX-XeLaTeX-008080?logo=latex&logoColor=white)
![Idiomas](https://img.shields.io/badge/idiomas-ES%20%7C%20EN-c0392b)

</div>

---

## ✨ Cómo funciona

El contenido vive separado de la presentación:

- **Datos:** cada idioma tiene un archivo R con cuatro tibbles: `work`, `skills`, `education` y `projects`.
- **Plantilla:** cada `.Rmd` define el encabezado (perfil, contacto, títulos de sección) y carga el archivo de datos de su idioma.
- **Render:** [`vitae`](https://pkg.mitchelloharawild.com/vitae/) convierte todo en LaTeX con la clase Awesome CV y lo compila a PDF.

```text
data/data_es.R ──► cv_es.Rmd ──┐
                               ├──► rmarkdown::render() ──► cv_es.pdf / cv_en.pdf
data/data_en.R ──► cv_en.Rmd ──┘
```

## 📁 Estructura

| Ruta | Contenido |
|---|---|
| `cv_es.Rmd` / `cv_en.Rmd` | Encabezado y secciones de cada versión |
| `data/data_es.R` / `data/data_en.R` | Experiencia, habilidades, educación y proyectos |
| `render.R` | Genera las dos versiones en un solo paso |
| `awesome-cv.cls` | Clase LaTeX de Awesome CV |
| `fonts/` | Roboto y FontAwesome usadas por la plantilla |

## 🚀 Generar los PDFs

**Requisitos**

- R ≥ 4.x con los paquetes `rmarkdown`, `vitae`, `dplyr`, `tibble`, `magrittr` y `xfun`
- Pandoc (viene con RStudio, o se instala aparte)
- Una distribución de LaTeX con XeLaTeX (TeX Live o TinyTeX)

```r
install.packages(c("rmarkdown", "vitae", "dplyr", "tibble", "magrittr", "xfun"))
```

**Render**

```bash
Rscript render.R
```

Genera `cv_es.pdf` y `cv_en.pdf` en la raíz del repositorio. Los PDFs y los archivos intermedios no se versionan (ver `.gitignore`).

## ✏️ Editar el contenido

1. Modifica `data/data_es.R` **y** `data/data_en.R`. Los bullets de cada entrada van en `list("...", "...")`, separados por comas.
2. Comprueba que los datos cargan:

   ```bash
   Rscript -e 'source("data/data_es.R"); stopifnot(all(c("work","skills","education","projects") %in% ls()))'
   Rscript -e 'source("data/data_en.R"); stopifnot(all(c("work","skills","education","projects") %in% ls()))'
   ```

3. Vuelve a generar con `Rscript render.R` y revisa que cada versión siga en dos páginas.

> **Paridad ES / EN:** las dos versiones deben tener los mismos proyectos, el mismo número de bullets y los mismos hechos. Cada idioma se redacta de forma natural, sin traducción literal.

<details>
<summary><b>Errores comunes</b></summary>

- **`unexpected string constant`:** falta una coma entre dos strings dentro de `list()`.
- **`could not find function "%>%"` o `mutate`:** `dplyr` o `magrittr` no están instalados.
- **El enlace de un proyecto sale como texto:** el chunk de proyectos arma el enlace con `\href{}` y `.protect = FALSE`. Por eso los textos de proyectos no deben llevar caracteres especiales de LaTeX (`& % $ # _ { }`) sin escapar.
- **Comillas en el YAML:** dentro de un valor entre comillas dobles, usa comillas simples para el código R en línea.

</details>

## 📜 Créditos

- Plantilla [Awesome CV](https://github.com/posquit0/Awesome-CV) de Claud D. Park (LPPL 1.3c)
- Paquete [vitae](https://github.com/mitchelloharawild/vitae) de Mitchell O'Hara-Wild
