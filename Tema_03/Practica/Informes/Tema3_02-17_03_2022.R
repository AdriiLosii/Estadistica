
setwd("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica")
#' Ejercicio 1
Ej1 <- readXL("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica/21_22GR_T3_sin tildes.xlsx", rownames = FALSE, 
    header = TRUE, na = "", sheet = "16", stringsAsFactors = TRUE)

with(Ej1, Hist(tiempo.ejec, scale = "frequency", breaks = "Sturges", col = "darkgray"))
with(Ej1, Hist(tiempo.ejec, scale = "frequency", breaks = seq(0,102,17), col = "lightblue", labels = T))
library(abind, pos = 18)
library(e1071, pos = 19)
numSummary(Ej1[, "tiempo.ejec", drop = FALSE], statistics = c("mean", "sd", "IQR", "quantiles"), quantiles = c(0, 0.25, 
    0.5, 0.75, 1))
binnedCounts(Ej1[, "tiempo.ejec", drop = FALSE], breaks = seq(0,102,17))
#'
#' Ejercicio 2
Ej2 <- readXL("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica/21_22GR_T3_sin tildes.xlsx", rownames = FALSE, 
    header = TRUE, na = "", sheet = "E1", stringsAsFactors = TRUE)
numSummary(Ej2[, c("servidor1", "servidor2", "servidor3"), drop = FALSE], statistics = c("mean", "sd", "IQR", "quantiles"), 
    quantiles = c(0, 0.25, 0.5, 0.75, 1))
Ej2 <- within(Ej2, {
    servidor <- as.factor(servidor)
})
numSummary(Ej2[, "tiempo.respuesta", drop = FALSE], groups = Ej2$servidor, statistics = c("mean", "sd", "IQR", "quantiles"), 
    quantiles = c(0, 0.25, 0.5, 0.75, 1))

