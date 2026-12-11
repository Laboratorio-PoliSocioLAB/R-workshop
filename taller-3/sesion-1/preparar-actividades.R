# Taller 3, sesión 1. Preparación para las actividades con Alemania.
# Ejecuta este script desde tu proyecto, que debe contener datos/ESS11e04_2.dta.
# La encuesta original se conserva en disco. No se exportan datos preparados.

library(tidyverse)
library(haven)

datos_actividad <- read_dta("datos/ESS11e04_2.dta") |>
  select(cntry, stflife, ppltrst, hincfel, agea, gndr, eisced) |>
  zap_labels() |>
  filter(cntry == "DE") |>
  transmute(
    satisfaccion_vida = stflife,
    confianza_social = ppltrst,
    dificultad = case_when(
      hincfel %in% 1:2 ~ "Sin dificultad",
      hincfel %in% 3:4 ~ "Con dificultad",
      .default = NA_character_
    ),
    dificultad = factor(dificultad,
                        levels = c("Sin dificultad", "Con dificultad")),
    edad = agea,
    sexo = factor(gndr, levels = c(1, 2), labels = c("Hombre", "Mujer")),
    educacion = case_when(
      eisced %in% 1:2 ~ "Baja",
      eisced %in% 3:5 ~ "Media",
      eisced %in% 6:7 ~ "Alta",
      .default = NA_character_
    ),
    educacion = factor(educacion, levels = c("Baja", "Media", "Alta"))
  )
