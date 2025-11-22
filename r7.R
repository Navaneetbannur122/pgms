x<-1:10
y<-c(2,4,6,8,10,9,7,5,3,1)
score<-c(45,60,23,52,65,45,85,95,50,12)
categories<-c("maths","english","biology","history")
values<-c(25,35,45,20)
plot(x,y,type="p",col="blue",main="1.basic plot",xlab="x_axis",ylab="y_lab")
hist(score,col="red",main="2.histogram")
pie(values,labels=categories,main="3.pie chart",col=rainbow(length(values)))
boxplot(score,main="4.boxplot of scores",ylab="x1",xlab="y1")
