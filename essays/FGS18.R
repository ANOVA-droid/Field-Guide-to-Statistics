# R-code for the FGS18: Fifty Cars and Three Models. The Trouble with Residuals
# by Elena Moltchanova
# 1-Dec-26

library(ggplot2)

d <- cars

# mph into kmh
d$x <- d$speed * 1.609344

# feet into meters
d$y <- d$dist * 0.3048

# plotting the data

ggplot(d, aes(x = x, y = y)) +
  geom_point(shape = 21, size = 3.5, stroke = 0.8,
             fill = "lightseagreen", colour = "darkgreen") +
  labs(x = "Speed (km/h)",
       y = "Stopping distance (m)") +
  theme_bw(base_size = 12) +
  theme(panel.grid = element_blank())+
  xlim(c(0,45))


# Fitting the three "same" models

m1 <- lm(y ~ 0+I(x^2), data=d)
m2 <- lm(I(sqrt(y)) ~ 0+x, data=d)
m3 <- lm(I(log(y)-2*log(x)) ~ 1, data=d)

# obtaining fitted values and pointwise confidence and prediction intervals
# on a grid of initial speeds

d.pred <- data.frame(x=seq(0,45,length.out=101))

square.interval <- function(z) {
  lo <- z[, "lwr"]
  hi <- z[, "upr"]
  
  cbind(
    fit = z[, "fit"]^2,
    lwr = ifelse(lo <= 0 & hi >= 0,
                 0, pmin(lo^2, hi^2)),
    upr = pmax(lo^2, hi^2)
  )
}

z1 <-predict(m1,newdata=d.pred,interval = 'confidence')
z2 <-predict(m2,newdata=d.pred,interval = 'confidence')
z2 <- square.interval(z2)
z3 <-predict(m3,newdata=d.pred,interval = 'confidence')+2*log(d.pred$x)

z1.p <-predict(m1,newdata=d.pred,interval = 'prediction')
z2.p <-predict(m2,newdata=d.pred,interval = 'prediction')
z2.p <- square.interval(z2.p)
z3.p <-predict(m3,newdata=d.pred,interval = 'prediction')+2*log(d.pred$x)

d.out <- data.frame(x = rep(d.pred$x,3),
                    y=c(z1[,1],z2[,1],exp(z3[,1])),
                    lo=c(z1[,2],z2[,2],exp(z3[,2])),
                    hi=c(z1[,3],z2[,3],exp(z3[,3])),
                    lop=c(z1.p[,2],z2.p[,2],exp(z3.p[,2])),
                    hip=c(z1.p[,3],z2.p[,3],exp(z3.p[,3])),
                    model=rep(c('M1','M2','M3'),rep(length(d.pred$x),3)))



# plotting predictions

ggplot(d, aes(x = x, y = y)) +
  geom_point(shape = 21, size = 1.5, stroke = 0.8,
             fill = "lightseagreen", colour = "darkgreen",alpha=.3) +
  geom_line(data=d.out,aes(group=model,col=model))+
  labs(x = "Speed (km/h)",
       y = "Stopping distance (m)") +
  theme_bw(base_size = 12) +
  theme(panel.grid = element_blank())+
  xlim(c(0,45))




# ... and confidence intervals

ggplot(d, aes(x = x, y = y)) +
  geom_point(shape = 21, size = 1.5, stroke = 0.8,
             fill = "lightseagreen", colour = "darkgreen",alpha=.1) +
  geom_line(data=d.out,aes(group=model,col=model))+
  geom_ribbon(data=d.out,aes(ymin=lo,ymax=hi,fill=model),alpha=.3)+
  labs(x = "Speed (km/h)",
       y = "Stopping distance (m)") +
  theme_bw(base_size = 12) +
  theme(panel.grid = element_blank())+
  xlim(c(0,45))


# and plotting prediction intervals

ggplot(d, aes(x = x, y = y)) +
  geom_point(shape = 21, size = 1.5, stroke = 0.8,
             fill = "lightseagreen", colour = "darkgreen",alpha=.1) +
  geom_line(data=d.out,aes(group=model,col=model))+
  geom_line(data=d.out,aes(group=model),lty=3)+
  geom_ribbon(data=d.out,aes(ymin=lo,ymax=hi,fill=model),alpha=.5)+
  geom_ribbon(data=d.out,aes(ymin=lop,ymax=hip,fill=model),alpha=.2)+
  geom_hline(aes(yintercept=0),col='gray70')+
  facet_wrap(~model,ncol = 3)+
  labs(x = "Speed (km/h)",
       y = "Stopping distance (m)") +
  theme_bw(base_size = 12) +
  theme(panel.grid = element_blank())+
  xlim(c(0,45))