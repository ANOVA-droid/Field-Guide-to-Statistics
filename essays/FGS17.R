# R-code for the FGS17: Separation and what to do with it
# by Elena Moltchanova
# 24-Nov-26

# producing the illustration in Figure 1, and the toy dataset
library(ggplot2)
library(gridExtra)


# dataset in 1A: continuous input, binary output
set.seed(1)
dA <- data.frame(x = c(runif(15,0,.3),runif(25,.5,1)))
dA$y <- (dA$x>.5)*1


# dataset in 1B: categorical input, binary output
dB <- data.frame(grp=c('A','B','C'),
                y=c(5, 0,10),
                n=c(20,20,20))




# fitting logistic regression to the dataset in Fig 1A (one categorical input, binary output)
m <- glm(y ~ x, family='binomial', data=dA)
summary(m)

# fitting logistic regression to the dataset in Fig 1B (one categorical input, binary output)
m <- glm(cbind(y,n-y)~grp,family='binomial', data=dB)
summary(m)



# producing the dataset in 1C: two continuous inputs and one binary output
set.seed(1)
dC <- data.frame(x1 = c(runif(15,0,.3),runif(25,.5,1)),x2=runif(40,0,1))
dC$y <- factor((dC$x1>.5)*(dC$x2>.5)*1)


# fitting logistic regression to the dataset in the figure 1C
m <- glm(y ~ x1+x2+x1*x2, family='binomial', data=dC)
summary(m)
