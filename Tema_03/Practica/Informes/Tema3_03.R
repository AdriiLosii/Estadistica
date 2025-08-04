
setwd("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica")
#' ---
#' title: "21-22GR practicas 23-25 marzo Tema 3sesion3"
#' author: "Adrian Losada Alvarez"
#' date: "`r Sys.Date()`"
#' output: html_document
#' ---
#'
#' ###### *Nota: copiaremos todos los enunciados y comentarios con lineas que van precedidas como esta por los simbolos* # y '. 
#' ###### *Las lineas e blanco tambien van precedidas de* #'.
#' 
#' ###### *Con este metodo obtendremos un informe con algunos problemas de lectura por no estar codificado en UTF8. Revisa las notas del tema 0 para corregirlos.*
#'
Ej5.1 <- readXL("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica/21_22GR_T3_sin tildes.xlsx", rownames = FALSE, 
    header = TRUE, na = "", sheet = "P1D1", stringsAsFactors = TRUE)
scatterplot(CPU ~ numero, regLine = FALSE, smooth = FALSE, boxplots = FALSE, data = Ej5)
cor(Ej5[, c("CPU", "numero")], use = "complete")
#' Interpretamos los resultado (signo y valor):
#' Signo +, relacion directa.
#' Correlacion proxima a 1, esto quiere decir que hay un alto grado de correlacion.
#'
#' Para las covarianzas cambiamos cor() por cov() y multiplicamos por ((n-1)/n)
(9/10)*cov(Ej5[, c("CPU", "numero")], use = "complete")
Ej5.2 <- readXL("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica/21_22GR_T3_sin tildes.xlsx", rownames = FALSE, 
    header = TRUE, na = "", sheet = "P1D2", stringsAsFactors = TRUE)
scatterplot(resistencia ~ distancia, regLine = FALSE, smooth = FALSE, boxplots = FALSE, data = Ej5)
cor(Ej5[, c("distancia", "resistencia")], use = "complete")
#' Interpretamos los resultado (signo y valor):
#' Signo -, relacion indirecta.
#' Correlacion proxima a 1, esto quiere decir que hay un alto grado de correlacion.
(9/10)*cov(Ej5[, c("distancia", "resistencia")], use = "complete")
#' Interpretamos los resultado (signo y valor):
#' La relacion entre las variables es inversa. Las variables tienden a variar en sentido contrario.
Ej5.3 <- readXL("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica/21_22GR_T3_sin tildes.xlsx", rownames = FALSE, 
    header = TRUE, na = "", sheet = "P1D3", stringsAsFactors = TRUE)
scatterplot(goma ~ plastico, regLine = FALSE, smooth = FALSE, boxplots = FALSE, data = Ej5)
cor(Ej5[, c("goma", "plastico")], use = "complete")
#' Interpretamos los resultado (signo y valor):
#' Signo +, relacion directa.
#' Correlacion no proxima a 1, esto quiere decir que no hay una relacion lineal.
(19/20)*cov(Ej5[, c("goma", "plastico")], use = "complete")
Ej4 <- readXL("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica/21_22GR_T3_sin tildes.xlsx", rownames = FALSE, 
    header = TRUE, na = "", sheet = "E1", stringsAsFactors = TRUE)
Ej4 <- within(Ej4, {
    servidor <- as.factor(servidor)
})
Boxplot(tiempo.respuesta ~ servidor, data = Ej4, id = list(method = "y"))
library(abind, pos = 18)
library(e1071, pos = 19)
numSummary(Ej4[, "tiempo.respuesta", drop = FALSE], groups = Ej4$servidor, statistics = c("mean", "sd", "IQR", "quantiles", 
    "skewness"), quantiles = c(0, 0.25, 0.5, 0.75, 1), type = "2")
Cajas16 <- readXL("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica/21_22GR_T3_sin tildes.xlsx", rownames = FALSE, 
    header = TRUE, na = "", sheet = "16", stringsAsFactors = TRUE)
Boxplot(~tiempo.ejec, data = Cajas2, id = list(method = "y"))

