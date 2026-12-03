# R-code for the FGS14: Seasonal Phenomena and Trigonometric Functions.
# by Elena Moltchanova
# 3-Nov-26

# Plotting Mauna Loa data

data(co2)
d <- data.frame(
  year  = floor(time(co2)),
  month = cycle(co2),
  time  = as.numeric(time(co2)),
  co2   = as.numeric(co2)
)


library(ggplot2)

ggplot(data=d)+
  geom_line(aes(x=time,y=co2),col='purple')+
  xlab('')+ylab(expression(CO[2]~(ppm)))+
  theme_bw()+
  theme(text=element_text(size=12))


# plotting annual dynamics (obs. - annual average)

d.yr.ave <- tapply(d$co2,d$year,mean)
d$co2.yr.ave <- d.yr.ave[d$year-1958]
d$co2m <- d$co2-d$co2.yr.ave

ggplot(data=d)+
  geom_line(aes(x=month,y=co2m,group=year),col='purple',alpha=.2)+
  scale_x_continuous(breaks=c(1:12),labels=c('J','F','M','A','M','J','J','A','S','O','N','D'))+
  xlab('Month')+ylab(expression(CO[2]~(ppm)))+
  theme_bw()+
  theme(text=element_text(size=12))


# fitting and plotting the model which treats month as a categorical input

m.cat <- lm(co2m ~ factor(month), data=d)

d.cat <- data.frame(month = 1:12)
d.cat$Estimate <- predict(m.cat, newdata = d.cat)

G1 <- 
  ggplot()+
  geom_bar(data=d.cat, aes(x=month,y=Estimate),fill='green2',col='darkgreen',stat='identity',alpha=.5)+
  geom_line(data=d,aes(x=month,y=co2m,group=year),col='purple',alpha=.2)+ # add detrended
  geom_hline(aes(yintercept=0))+
  scale_x_continuous(breaks=c(1:12),labels=c('J','F','M','A','M','J','J','A','S','O','N','D'))+
  theme_bw()+theme(text=element_text(size=12))+xlab('Month')+ylab(expression(CO[2]~(ppm)))+
  ggtitle("Categorical Month")

# fitting and plotting the model which uses trigonometric functions and treats month as a continuous input

m.trig <- lm(co2m ~ sin(month/12*2*pi)+cos(month/12*2*pi), data=d)

d.trig <- data.frame(month=seq(.5,12.5,.1))
d.trig$Est <- predict(m.trig,newdata=d.trig)


G2 <-
  ggplot()+
  geom_line(data=d.trig,aes(x=month,y=Est),col='orange',lwd=2)+
  geom_line(data=d,aes(x=month,y=co2m,group=year),col='purple',alpha=.2)+ # add detrended
  geom_hline(aes(yintercept=0))+
  scale_x_continuous(breaks=c(1:12),labels=c('J','F','M','A','M','J','J','A','S','O','N','D'))+
  theme_bw()+theme(text=element_text(size=12))+xlab('Month')+ylab(expression(CO[2]~(ppm)))+
  ggtitle("Trigonometric, 1st order")

gridExtra::grid.arrange(G1,G2,ncol=2)

# same with more trigonometric terms.
m.trig2 <- lm(co2m ~ sin(month/12*2*pi)+cos(month/12*2*pi)+
                sin(2*month/12*2*pi)+cos(2*month/12*2*pi), data=d)

d.trig$Est2 <-predict(m.trig2,newdata=d.trig)


ggplot()+
  geom_line(data=d.trig,aes(x=month,y=Est2),col='red',lwd=2)+
  geom_line(data=d.trig,aes(x=month,y=Est),col='orange',lwd=2,lty=2)+
  geom_line(data=d,aes(x=month,y=co2m,group=year),col='purple',alpha=.2)+ # add detrended
  geom_hline(aes(yintercept=0))+
  scale_x_continuous(breaks=c(1:12),labels=c('J','F','M','A','M','J','J','A','S','O','N','D'))+
  theme_bw()+theme(text=element_text(size=12))+xlab('Month')+ylab(expression(CO[2]~(ppm)))+
  ggtitle("Trigonometric, 2nd order")

# The fully correct way to fit a model (not shown in the essay)
# would be to fit the time trend and seasonal variation together
# for example:

m.full <- lm(co2 ~ I(time-1959)+I((time-1959)^2)+ # quadratic trend
               sin(month/12*2*pi)+cos(month/12*2*pi)+ # first harmonic
                sin(2*month/12*2*pi)+cos(2*month/12*2*pi), # second harmonic
             data=d) 

# and a way to test whether the second harmonic is necessary at all:

m.full1 <- lm(co2 ~ I(time-1959)+I((time-1959)^2)+ # quadratic trend
               sin(month/12*2*pi)+cos(month/12*2*pi), # first harmonic
               data=d) 

anova(m.full,m.full1)

# yes!

