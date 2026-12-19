rm(list=ls()) 
discatcoef.ols <- c(0,0,-1.343696 ,-2.157111, -2.708346,-3.709975,-4.588826)
discatcoef.pqmle <- c(0,0,-.112461,,-.728312,-.5359847,-1.520853,-1.698388)
#discatcoef.sim <- c(0,0,-.6870514,-1.182677,-1.987724,-2.73127,-3.105663)
#discatcoef.sim <- c(0,0,-1.555,-1.952,-2.873,-3.526,-3.933)
discatcoef.sim <- c(0,0,-.97,-1.797,-2.047,-3.225,-3.545)
#standard errors for the distance interval dummies.
discatse.sim <- c(.445,.419,.417,.402,.405)
discatse.ols <- c(.307,.325,.381,.335,.351)

dish <- discatcoef.ols
dishse <- discatse.ols
#constant is 17.3
minm <- 100
maxm <- 20000/1.6
disw.miles <- c(100,375,750,1500,3000,6000,maxm)
midpoints <- c(375/2,(375+750)/2,(750+1500)/2,(1500+3000)/2,(3000+6000)/2,(6000+maxm)/2)
disw <-1.6*disw.miles
D <- seq(from=1,to=12500,by=1)
#iden <- rep(1,12500)
theta.ols <- 1.27
theta.pqmle <- 0.565
#theta.sim <- 0.958
theta.sim <- 1.028
theta <-  theta.ols
#distcost.grav <- (24.95-17.3)-theta*log(D)
distcost.midpoints <- c(0,-theta*log(midpoints[2]/midpoints[1]),
-theta*log(midpoints[3]/midpoints[1]),-theta*log(midpoints[4]/midpoints[1]),
-theta*log(midpoints[5]/midpoints[1]),-theta*log(midpoints[6]/midpoints[1]))
#constant is 24.95
ci.lo <- dish[3:7]-2*dishse
ci.hi <- dish[3:7]+2*dishse

pdf("eaton_dist_level_ols.pdf",height=5,width=7,family="Helvetica",bg="white")
par(mar=c(4, 4, 1, 1) + 0.1)
plot(disw.miles,dish,type="S",xlim=c(minm,maxm),lwd=2,
ylab="Reduction in log FDI stock", xlab="distance (miles)",
ylim=c(min(ci.lo),max(distcost.midpoints)))
lines(midpoints,distcost.midpoints,col="red",type="b",lwd=2,pch=15)
arrows(midpoints[2:6],ci.lo,midpoints[2:6],ci.hi,length=.15,angle=90,code=3)
legend(x="topright",lwd=2,pch=c(NA,15),lty=c(1,1),col=c("black","red"),text.col=c("black","red"),legend=c("Non-parametric using Eaton-Kortum thresholds","Constant elasticity at midpoints"))
dev.off()
pdf("eaton_dist_log_ols.pdf",height=5,width=7,family="Helvetica",bg="white")
par(mar=c(4, 4, 1, 1) + 0.1)
plot(disw.miles,dish,log="x",type="S",xlim=c(minm,maxm),lwd=2,
ylab="Reduction in log FDI stock", xlab="distance (miles, log scale)",
ylim=c(min(ci.lo),max(distcost.midpoints)))

#lines(D,distcost.grav,col="red")
lines(midpoints,distcost.midpoints,col="red",type="b",lwd=2,pch=15)
arrows(midpoints[2:6],ci.lo,midpoints[2:6],ci.hi,length=.15,angle=90,code=3)

legend(x="bottomleft",lwd=2,pch=c(NA,15),lty=c(1,1),col=c("black","red"),text.col=c("black","red"),legend=c("Non-parametric using Eaton-Kortum thresholds","Constant elasticity at midpoints"))

dev.off()
