# R-code for the FGS09: Help: My Data are not Normal!
# by Elena Moltchanova
# 06-Oct-26

# plot for the illustration of a fairly decent QQ-plot for a really bad regression model

set.seed(1)
x <- runif(100,0,1)
y <- 100*(x-.6)^2+rnorm(100,0,.1)

par(mfrow=c(1,3))
m <- lm(y~x)

plot(x,y,main='Data'); abline(a=m$coef[1],b=m$coef[2],col='red')

plot(m,1)

plot(m,2)