library(foreign)
rm(list=ls())
# France colonized Ivory Coast, indep in 1960
colrel.1 <- c("FRA","CIV",1960)
# Britain's colonization of Ghana, indep in 1957
colrel.2 <- c("GBR","GHA",1957)
########data availability years
col1.year <- 1960
col2.year <- 1955
start.year <- min(col1.year,col2.year)
#################################################
# Netherlands colonizied Suriname
#colrel.1 <- c("NLD","SUR",1975)
# Britain colonized Guyana
#colrel.2 <- c("GBR","GUY",1966)
#col1.year <- 1960
#col2.year <- 1955
#start.year <- min(col1.year,col2.year)
#end.year <- c(2006,2006)
#########################################################
# Netherlands colonizied Indonesia
#colrel.1 <- c("NLD","IDN",1949)
# Britain colonized Malaysia
#colrel.2 <- c("GBR","MYS",1957)
#col1.year <- 1949
#col2.year <- 1966
#start.year <- min(col1.year,col2.year)
#end.year <- c(2006,2006)
##################################################
# France colonizied Madagascar
#colrel.1 <- c("FRA","MDG",1960)
# Portugal colonized Mozambique
#colrel.2 <- c("PRT","MOZ",1975)
#col1.year <- 1955
#col2.year <- 1955
#start.year <- min(col1.year,col2.year)
#end.year <- c(2006,2006)


# France colonizied Reunion (still part of france)
#colrel.1 <- c("FRA","REU",2050)
#Britain colonized Mauritius (after taking it from France)
#colrel.2 <- c("GBR","MUS",1968)
#col1.year <- 1958
#col2.year <- 1958
#start.year <- min(col1.year,col2.year)
#end.year <- c(1996,2006)

# France colonizied also colonized Guadeloupe (still part of france)
#colrel.1 <- c("FRA","GLP",2050)
# Britain colonized Jamaica
#colrel.2 <- c("GBR","JAM",1962)
#col1.year <- 1959
#col2.year <- 1949
#start.year <- min(col1.year,col2.year)
#end.year <- c(1996,2006)


###################################################################################
figfilename <- paste("compare_",colrel.1[2],"_",colrel.2[2],".pdf",sep="")
#########################################################################
data.all <- subset(read.dta("../Regressions/col_regfile08.dta"),select=c(iso.o,iso.d,year,flow,gdp.o,gdp.d)) 
attach(data.all)
destlist <- (iso.d==colrel.2[1] |iso.d==colrel.1[1] |iso.d==colrel.2[2] |iso.d==colrel.1[2]) 
origlist <- (iso.o==colrel.2[1] |iso.o==colrel.1[1] |iso.o==colrel.2[2] |iso.o==colrel.1[2]) 
timerange <- year>=start.year
detach(data.all)

data.subset <- subset(data.all,origlist & destlist &timerange)
rm(data.all)
attach(data.subset)
########data availability year ranges
year.1 <- year[iso.d==colrel.1[1] &iso.o==colrel.1[2] & year>=col1.year & year<=end.year[1]]
year.2 <- year[iso.d==colrel.2[1] &iso.o==colrel.2[2] & year>=col2.year & year<=end.year[2]]
year.a <- seq(from=start.year,to=2006,by=1)
gdp.met1 <- gdp.d[iso.d==colrel.1[1] &iso.o==colrel.2[2]]
gdp.met2 <- gdp.d[iso.d==colrel.2[1] & iso.o==colrel.2[2]]
empire.gdprat <- gdp.met1/gdp.met2
x.col1.met1 <- flow[iso.d==colrel.1[1] &iso.o==colrel.1[2] & year>=col1.year]
x.col1.met2 <- flow[iso.d==colrel.2[1] &iso.o==colrel.1[2] & year>=col1.year]
x.col2.met1 <- flow[iso.d==colrel.1[1] &iso.o==colrel.2[2] & year>=col2.year]
x.col2.met2 <- flow[iso.d==colrel.2[1] &iso.o==colrel.2[2] & year>=col2.year]
#
x.met1.col1 <- flow[iso.o==colrel.1[1] &iso.d==colrel.1[2] & year>=col1.year]
x.met2.col1 <- flow[iso.o==colrel.2[1] &iso.d==colrel.1[2] & year>=col1.year]
###added the code below to replace zeros with the minimum positive recorded value
# x.met2.col1[x.met2.col1==0] <- min(x.met2.col1[x.met2.col1>0])
#########
#x.met1.col2 <- flow[iso.o==colrel.1[1] &iso.d==colrel.2[2] & year>=col1.year]
#x.met2.col2 <- flow[iso.o==colrel.2[1] &iso.d==colrel.2[2] & year>=col1.year]
x.met1.col2 <- flow[iso.o==colrel.1[1] &iso.d==colrel.2[2] & year>=col2.year]
x.met2.col2 <- flow[iso.o==colrel.2[1] &iso.d==colrel.2[2] & year>=col2.year]

max.rat <- 1000
min.rat <- 1/1000

x.col1.rat <- x.col1.met1/x.col1.met2
x.col1.rat <- pmin(x.col1.rat,max.rat)
length(x.col1.rat)
uplim <- c(1,1,1,1)
uplim[1] <- max(x.col1.rat)
lolim <- c(1,1,1,1)
lolim[1] <- min(x.col1.rat)

x.col2.rat <- x.col2.met1/x.col2.met2
x.col2.rat <- pmax(x.col2.rat,min.rat)
length(x.col2.rat)
uplim[2] <- max(x.col2.rat)
lolim[2] <- min(x.col2.rat)

m.col1.rat <- x.met1.col1/x.met2.col1
m.col1.rat <- pmin(m.col1.rat,max.rat)
length(m.col1.rat)
uplim[3] <- max(m.col1.rat)
lolim[3] <- min(m.col1.rat)

m.col2.rat <- x.met1.col2/x.met2.col2
length(m.col2.rat)
uplim[4] <- max(m.col2.rat)
lolim[4] <- min(m.col2.rat)

pdf(figfilename,height=5,width=7,family="Helvetica")
par(mar=c(2,4,1,1))
par(las=1)
plot(year.a,empire.gdprat,ylab=paste("ratio:",colrel.1[1],"/",colrel.2[1]," (log scale)",sep=""),
xlab="",type="l",
lty="dashed",col="black",ylim=c(min(lolim),max(uplim)),log="y",yaxt="n",lwd=3)
myticks <- c(0.001,0.002,0.005,0.01,0.02,.05,.1,.2,.5,1,2,5,10,20,50,100,200,500,1000)
mylabs <- c("1/1000","1/500","1/200","1/100","1/50","1/20","1/10","1/5","1/2","1","2","5","10","20","50","100","200","500","1000")
axis(side=2,at=myticks,labels=mylabs)
lines(year.1,x.col1.rat,col="blue",lwd=2,type="o",pch="x")
lines(year.2,x.col2.rat,col="red",lwd=2,type="o",pch="x")
lines(year.1,m.col1.rat,col="blue",lwd=2)
lines(year.2,m.col2.rat,col="red",lwd=2)
#####independence lines
abline(v=colrel.1[3],col="blue")
abline(v=colrel.2[3],col="red")
######parity###############
abline(h=1,col="black")
#############specific labels:######################################
if(colrel.1[2]=="CIV" & colrel.2[2]=="GHA") {
text(1982,1.5,"GDP",col="black")
text(1985,7,"Ivory Coast",col="blue",pos=3)
text(1975,0.1,"Ghana",col="red",pos=3)
text(1955.5,.17,"Ghana independent from UK",srt=90,pos=4,col="red")
text(colrel.1[3],.11,"Ivory Coast independent from France",srt=90,pos=4,col="blue")
}

if(colrel.1[2]=="SUR" & colrel.2[2]=="GUY") {
text(1970,empire.gdprat[year.a==1970],"GDP",col="black",pos=3)
text(1990,m.col1.rat[year.1==1990],"Suriname",col="blue",pos=3)
text(1983,x.col2.rat[year.2==1983],"Guyana",col="red",pos=1)
text(colrel.1[3],min(lolim),"Suriname independent from Netherlands",srt=90,pos=4,col="blue")
text(colrel.2[3],min(lolim),"Guyana independent from UK",srt=90,pos=4,col="red")
}
if(colrel.1[2]=="IDN" & colrel.2[2]=="MYS") {
text(1955,empire.gdprat[year.a==1955],"GDP",col="black",pos=3)
text(1977,x.col1.rat[year.1==1977],"Indonesia",col="blue",pos=3)
text(1975,m.col2.rat[year.2==1975],"Malaysia",col="red",pos=1)
text(colrel.1[3],min(lolim),"Indonesia independent from Netherlands",srt=90,pos=4,col="blue")
text(colrel.2[3],min(lolim),"Malaysia independent from UK",srt=90,pos=4,col="red")
}

if(colrel.1[2]=="MDG" & colrel.2[2]=="MOZ") {
text(1968,empire.gdprat[year.a==1968],"GDP",col="black",pos=3)
text(1989,x.col1.rat[year.1==1989],"Madagascar",col="blue",pos=3)
text(1999,x.col2.rat[year.2==1999],"Mozambique",col="red",pos=2)
text(colrel.1[3],min(lolim),"Madagascar independent from France",srt=90,pos=4,col="blue")
text(colrel.2[3],min(lolim),"Mozambique independent from Portugal",srt=90,pos=4,col="red")
mtext("Capped at 1000",side=3,line=-1,col="blue")
}
if(colrel.1[2]=="REU" & colrel.2[2]=="MUS") {
text(1965,empire.gdprat[year.a==1965],"GDP",col="black",pos=3)
text(1996,m.col1.rat[year.1==1996],"Reunion",col="blue",pos=4)
text(1996,x.col1.rat[year.1==1996],"(France)",col="blue",pos=4)
text(1995,x.col2.rat[year.2==1995],"Mauritius",col="red",pos=1)
text(colrel.2[3],0.02,"Mauritius independent from UK",srt=90,pos=4,col="red")
text(1964,min.rat,labels="Floored at 0.001",col="red",pos=4)
}
if(colrel.1[2]=="GLP" & colrel.2[2]=="JAM") {
text(1990,empire.gdprat[year.a==1990],"GDP",col="black",pos=3)
text(1996,500,"Guadeloupe",col="blue",pos=4)
text(1996,200,"(France)",col="blue",pos=4)
text(1968,x.col2.rat[year.2==1968],"Jamaica",col="red",pos=4)
text(colrel.2[3],min.rat,"Jamaica independent from UK",srt=90,pos=4,col="red")
text(1972,1000,labels="Capped at 1000",pos=1,col="blue")

}

dev.off()


detach(data.subset)