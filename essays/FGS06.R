# R-code for the FGS06: Simple Regression and Simpson's paradox
# by Elena Moltchanova
# 15-Sep-26

# plot for the illustration of the simpson's paradox

rm(list=ls())
library(ggplot2)

set.seed(1)
x <- c(runif(30,0,2),runif(40,1,3.5))
g <- rep(0:1,c(30,40))
y <- 6+8*g-(2+.2*g)*x+rnorm(70,0,1)

d <- data.frame(x=x,y=y,Group=factor(c('A','B')[g+1]),g=g)

m0 <- lm(y ~ x, data=d)
mx <- lm(y ~ x*g, data=d)

d.pred0 <- data.frame(x=seq(0,3.5,by=.1))
d.pred0$y <- predict(m0,newdata=d.pred0)

d.pred1 <- expand.grid(x=seq(0,3.5,.1),g=0:1)
d.pred1$Group <- factor(c('A','B')[d.pred1$g+1])

d.pred1$y <- predict(mx,newdata=d.pred1)


ggplot()+
  geom_point(data=d,aes(x=x,y=y,col=Group),
             size=3,alpha=.8)+
  geom_line(data=d.pred0,aes(x=x,y=y))+
  geom_line(data=d.pred1,aes(x=x,y=y,group=g),lty=2)+
  theme_bw()+
  theme(text=element_text(size=12))+
  scale_color_manual(values=c('orange','limegreen'))