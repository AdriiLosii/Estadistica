#' ---
#' title: ""
#' author: "Adrian Losada Alvarez"
#' date: "`r Sys.Date()`"
#' output: html_document
#' ---
#'
#' ###### *Nota: copiaremos todos los enunciados y comentarios con l�neas que van precedidas como esta por los s�mbolos* # y '. 
#' ###### *Las l�neas e blanco tambi�n van precedidas de* #'.
#' 
#' ###### *Con este m�todo obtendremos un informe con algunos problemas de lectura por no estar codificado en UTF8. Revisa las notas del tema 0 para corregirlos.*
#'
#' **Ejercicio 19b boletin 3:**
E19b <- readXL("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica/21_22GR_T3_sin tildes.xlsx", rownames = FALSE, 
    header = TRUE, na = "", sheet = "19", stringsAsFactors = TRUE)
with(E19b, (t.test(sensor.avion, sensor.tierra, alternative = "two.sided", conf.level = 0.98, paired = TRUE)))
#' **Ejercicio 5 del boletin 3:**
#' Antes de importar datos ya podemos calcular los cuantiles.
qchisq(c(0.025), df = 9, lower.tail = FALSE)
qchisq(c(0.975), df = 9, lower.tail = FALSE)
#' Rcmdr no tiene menu para estimar una varianza, si para 2 varianzas.
#' Hay que emplear alguna funcion para este fin.
#' install.packages("TeachingDemos")
library(TeachingDemos)
#' Como paso previo necesitamos cargar los datos.
E5 <- readXL("E:/Robotica/1_Curso_2_Cuatri/Estadistica/Tema_03/Practica/21_22GR_T3_sin tildes.xlsx", 
    rownames = FALSE, header = TRUE, na = "", sheet = "5", stringsAsFactors = TRUE)
#' Una vez importados los datos, necesitamos filtrar el archivo de datos y quedarnos solo con datos del robot A.
robotA<-E5[1:10]
sigma.test(robotA$acabado, conf.level=0.95)
t.test(acabado ~ robot, alternative = "two.sided", conf.level = 0.98, var.equal = TRUE, data = E5)
with(E5, tapply(acabado, robot, var, na.rm = TRUE))
var.test(acabado ~ robot, alternative = "two.sided", conf.level = 0.95, data = E5)
#' El intervalo anterior es para A/B y para el del enunciado, podemos hacer los inversos.
1/0.546522
1/8.858373
#' a)
#' Cola izquierda:
pt(c(3.5), df = 7, lower.tail = TRUE)
#' b)
#' Cuantil:
qt(c(0.025), df = 15, lower.tail = FALSE)
#' c)
#' Probabilidad:
pchisq(c(22), df = 8, lower.tail = TRUE)
#' d)
#' Cuantil:
qchisq(c(0.05), df = 22, lower.tail = FALSE)
#' e)
#' Probabilidad:
pf(c(0.25), df1 = 7, df2 = 5, lower.tail = TRUE)
#' f)
#' Cuantil:
qf(c(0.05), df1 = 8, df2 = 12, lower.tail = FALSE)

