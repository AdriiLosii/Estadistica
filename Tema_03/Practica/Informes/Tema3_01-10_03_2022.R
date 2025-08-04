#' ---
#' title: "Pon una cabecera"
#' author: "Your Name"
#' date: "`r Sys.Date()`"
#' output: html_document
#' ---
#'
#' ###### *Nota: copiaremos todos los enunciados y comentarios con lineas que van precedidas como esta por los simbolos* # y '. 
#' ###### *Las lineas e blanco tambien van precedidas de* #'.
#' 
#' ###### *Con este metodo obtendremos un informe con algunos problemas de lectura por no estar codificado en UTF8. Revisa las notas del tema 0 para corregirlos.*
#'
local({
    .x <- seq(-2.581, 10.581, length.out = 1000)
    plotDistr(.x, dnorm(.x, mean = 4, sd = 2), cdf = FALSE, xlab = "x", ylab = "Density", main = paste("Normal Distribution:  Mean=4, Standard deviation=2"))
})
local({
    .x <- seq(-5.041, 5.041, length.out = 1000)
    plotDistr(.x, dt(.x, df = 8), cdf = FALSE, xlab = "x", ylab = "Density", main = paste("t Distribution:  Degrees of freedom=8"))
})
local({
    .x <- seq(5.398, 47.498, length.out = 1000)
    plotDistr(.x, dchisq(.x, df = 20), cdf = FALSE, xlab = "x", ylab = "Density", main = paste("ChiSquared Distribution:  Degrees of freedom=20"))
})
local({
    .x <- seq(1.265, 31.42, length.out = 1000)
    plotDistr(.x, dchisq(.x, df = 10), cdf = FALSE, xlab = "x", ylab = "Density", main = paste("ChiSquared Distribution:  Degrees of freedom=10"))
})
local({
    .x <- seq(0.158, 22.105, length.out = 1000)
    plotDistr(.x, dchisq(.x, df = 5), cdf = FALSE, xlab = "x", ylab = "Density", main = paste("ChiSquared Distribution:  Degrees of freedom=5"))
})
local({
    .x <- seq(20.137, 82.876, length.out = 1000)
    plotDistr(.x, dchisq(.x, df = 45), cdf = FALSE, xlab = "x", ylab = "Density", main = paste("ChiSquared Distribution:  Degrees of freedom=45"))
})
local({
    .x <- seq(0.024, 73.631, length.out = 1000)
    plotDistr(.x, df(.x, df1 = 5, df2 = 4), cdf = FALSE, xlab = "x", ylab = "Density", main = paste("F Distribution:  Numerator df = 5, Denominator df = 4"))
})
local({
    .x <- seq(0, 106.219, length.out = 1000)
    plotDistr(.x, df(.x, df1 = 1, df2 = 4), cdf = FALSE, xlab = "x", ylab = "Density", main = paste("F Distribution:  Numerator df = 1, Denominator df = 4"))
})
local({
    .x <- seq(0.016, 2305619.423, length.out = 1000)
    plotDistr(.x, df(.x, df1 = 5, df2 = 1), cdf = FALSE, xlab = "x", ylab = "Density", main = paste("F Distribution:  Numerator df = 5, Denominator df = 1"))
})
local({
    .x <- seq(0.025, 39.719, length.out = 1000)
    plotDistr(.x, df(.x, df1 = 5, df2 = 5), cdf = FALSE, xlab = "x", ylab = "Density", main = paste("F Distribution:  Numerator df = 5, Denominator df = 5"))
})


#' a) Probabilidades y cuantiles en distribuciones t de Student.
#' Probabilidades:
pt(c(4.14), df = 10, lower.tail = FALSE)
pt(c(2.6), df = 15, lower.tail = TRUE)
pt(c(0.8), df = 5, lower.tail = TRUE)
pt(c(-0.8), df = 5, lower.tail = TRUE)
#' Cuantiles:
qt(c(0.05), df = 30, lower.tail = FALSE)
qt(c(0.9), df = 12, lower.tail = FALSE)
#' b)  Probabilidades y cuantiles en distribuciones chi?cuadrado.
#' Probabilidades:
pchisq(c(21), df = 12, lower.tail = FALSE)
pchisq(c(15), df = 27, lower.tail = TRUE)
#' Cuantiles:
qchisq(c(0.05), df = 20, lower.tail = FALSE)
qchisq(c(0.99), df = 12, lower.tail = FALSE)
#' c)  Probabilidades y cuantiles en distribuciones F de Fisher Snedecor.
#' Probabilidades:
pf(c(2.64), df1 = 8, df2 = 15, lower.tail = FALSE)
#' Cuantiles:
qf(c(0.01), df1 = 9, df2 = 12, lower.tail = FALSE)
qf(c(0.95), df1 = 10, df2 = 10, lower.tail = FALSE)

