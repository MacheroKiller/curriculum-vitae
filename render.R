# Renderiza la hoja de vida en ambos idiomas: Rscript render.R
for (f in c("cv_es.Rmd", "cv_en.Rmd")) rmarkdown::render(f)
