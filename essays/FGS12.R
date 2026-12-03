# R-code for the FGS12: Star plots and Chernoff faces.
# by Elena Moltchanova
# 27-Oct-26

# R-code for figures in the essays

# the star plot for  mtcars data:

data(mtcars)

palette(rainbow(12, s = 0.6, v = 0.75))
stars(mtcars[, 1:7], len = 0.8, key.loc = c(12, 1.5),
      main = "Motor Trend Cars", draw.segments = TRUE,
      ncol=5, flip.labels=F,cex=.8)

# Chernoff faces plot for mtcars data:

library(aplpack)
faces(mtcars[,1:7], ncol.plot=6, cex=1, print.info=F)


# an example of a scatter plot of faces using longley data

data(longley)
ff <- faces(longley[],plot=F,print.info = F)
plot(longley[,c('GNP','Unemployed')],ty='n')
plot.faces(ff,y.pos=longley$Unemployed,x.pos=longley$GNP,
           width=35, height=45,cex=1
)
