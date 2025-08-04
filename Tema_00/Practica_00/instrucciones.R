
load("C:/Users/adrian.losada.alvare/Desktop/RT.RData")
with(RT, Hist(volume, groups = weekday, scale = "frequency", breaks = "Sturges", col = "darkgray"))
library(abind, pos = 18)
library(e1071, pos = 19)
numSummary(RT[, "precip", drop = FALSE], groups = RT$weekday, statistics = c("mean", "sd", "IQR", 
    "quantiles"), quantiles = c(0, 0.25, 0.5, 0.75, 1))
RT <- within(RT, {
    summer <- as.factor(summer)
})
numSummary(RT[, c("precip", "volume"), drop = FALSE], groups = RT$summer, statistics = c("mean", "sd", 
    "IQR", "quantiles"), quantiles = c(0, 0.25, 0.5, 0.75, 1))
mean(volume)
str(TR)
mean(RT$volume)
str(RT)
with(RT, mean(volume))
mean(RT[,"volume"])
mean(RT[, 9])
save("RT", file = "E:/Robótica/1_Curso_2_Cuatri/Estadistica/Práctica_tema_0/RT.RData")

