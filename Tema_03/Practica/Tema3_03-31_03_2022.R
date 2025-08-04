#' ---
#' title: "Intervalos de confianza"
#' author: "Adrian Losada Alvarez"
#' date: "`r Sys.Date()`"
#' output: html_document
#' ---
#'
#' ###### *Nota: copiaremos todos los enunciados y comentarios con líneas que van precedidas como esta por los símbolos* # y '. 
#' ###### *Las líneas e blanco también van precedidas de* #'.
#' 
#' ###### *Con este método obtendremos un informe con algunos problemas de lectura por no estar codificado en UTF8. Revisa las notas del tema 0 para corregirlos.*
#'
#' **Realizamos el ejercicio 2 del boletin del tema 3**
#' Caso 1 apareado, caso 2 independiente.
#' La identificacion de los parametros, los estimadores y la estimacion puntual esta en la tranparencia 24.
#' La media de la muestra y la varianza muestral son estimadores insesgados, eso significa que por término medio el valor de estimación es cero (transparencia 28), el valor medio del estimador coincide con el valor estimar (transparencia 28).
Ej2C1 <- readXL("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica/21_22GR_T3_sin tildes.xlsx", rownames = FALSE, 
    header = TRUE, na = "", sheet = "P2D1", stringsAsFactors = TRUE)
Ej2C1$D <- with(Ej2C1, sistema.A - sistema.B)
library(abind, pos = 18)
library(e1071, pos = 19)
numSummary(Ej2C1[, "D", drop = FALSE], statistics = c("mean", "sd", "quantiles"), quantiles = c(0, 
    0.25, 0.5, 0.75, 1))
#' Para la varianza elevamos al cuadrado la sd (desviacion estandar):
13.30873^2
E2C2 <- readXL("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica/21_22GR_T3_sin tildes.xlsx", 
    rownames = FALSE, header = TRUE, na = "", sheet = "P2D2", stringsAsFactors = TRUE)
numSummary(E2C2[, c("Programa.A", "Programa.B"), drop = FALSE], groups = E2C2$programa, statistics = c("mean", 
    "sd", "quantiles"), quantiles = c(0, 0.25, 0.5, 0.75, 1))
#' Comentamos las siguientes 3 lineas para acelerar el proceso de guardado del archivo de instrucciones.
#' install.packages("animation")
#' library(animation)
#' conf.int(level=0.95)
#' **Ejercicio 19**
E19 <- readXL("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica/21_22GR_T3_sin tildes.xlsx", 
    rownames = FALSE, header = TRUE, na = "", sheet = "19", stringsAsFactors = TRUE)
with(E19, (t.test(temperatura.lugar.fijo, alternative = "two.sided", mu = 0, conf.level = 0.95)))
numSummary(E19[, "temperatura.lugar.fijo", drop = FALSE], statistics = c("mean", "sd"), quantiles = c(0, 
    0.25, 0.5, 0.75, 1)))
with(E19, (t.test(sensor.avion, sensor.tierra, alternative = "two.sided", conf.level = 0.98, paired = TRUE)))

rmarkdown::render("Tema3_03-31_03_2022.R")

