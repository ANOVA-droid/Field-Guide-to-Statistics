# R-code for the FGS05: Regression variable selection one at a time and why it is not a good idea
# by Elena Moltchanova
# 8-Sep-26


rm(list=ls())
set.seed(1763)

# producing an illustration dataset where y is a linear function of x, z and their interaction

N <- 100
x1 <- runif(N,-1,1)
x2 <- runif(N,-5,5)

y <- x1*x2+rnorm(N,0,5)

d <- data.frame(x1=x1,x2=x2,y=y)

# fitting one-input-at-a-time models

m.x.only <- lm(y~x1, data=d)
summary(m.x.only)

m.z.only <- lm(y~x2, data=d)
summary(m.z.only)

# fitting the correct model

m.xz <- lm(y ~ x1*x2, data=d)
summary(m.xz)



# producing the plots of x1 vs. y and x2 vs. y
# apparent lack of correlation

library(ggplot2)

G1 <- 
ggplot(data = d) +
  geom_point(aes(x = x1, y = y), col='gray',
             size = 2, alpha = 0.5) +
  geom_point(aes(x = x1, y = y), pch=1, col='gray10',
             size = 2, alpha = 0.5) +
  theme_bw()+
  xlab(expression(X[1]))+
  ylab(expression(Y))+
  theme(text=element_text(size=12))

G2 <- 
  ggplot(data = d) +
  geom_point(aes(x = x2, y = y), col='gray',
             size = 2, alpha = 0.5) +
  geom_point(aes(x = x2, y = y), pch=1, col='gray10',
             size = 2, alpha = 0.5) +
  theme_bw()+
  xlab(expression(X[2]))+
  ylab(expression(Y))+
  theme(text=element_text(size=12))

library(gridExtra)

GG <- grid.arrange(G1,G2,nrow=1)


# adding fitted curves of y vs. x1 conditional on a range of values of x2

d.pred <- expand.grid(x1=seq(-1,1,1),x2=seq(-3,3,2))
d.pred$y <- predict(m.xz,newdata=d.pred)

ggplot(data = d) +
  geom_point(aes(x = x1, y = y, colour = x2),
             size = 2, alpha = 0.2) +
  geom_point(aes(x = x1, y = y, colour = x2),
             size = 2, pch=1) +
  geom_line(data=d.pred,aes(x=x1,y=y,group=x2,colour=x2))+
  geom_line(data=d.pred,aes(x=x1,y=y,group=x2),lty=3)+
  scale_colour_gradient2(
    name = expression(X[2]),
    low = "blue",
    mid = "yellow",
    high = "red3",
    midpoint = 0
  ) +
  theme_bw() +
  xlab(expression(X[1])) +
  ylab(expression(Y)) +
  theme(text = element_text(size = 12))
