x<-c(2,-4,6,-8,10)
y<-c(1,-3,5,-7,9)
result_x<-ifelse(x>0,"positive","non-positive")
result_y<-ifelse(y>0,"positive","non-positive")
print("reesult of x vector:")
print(result_y)
print("result of y vector:")
print(result_y)

number<-c(2,4,5,6,8,7,+9)
for (num in number) 
  {
  if(num<0)
    {
    stop("error:negative number encountered")
    }else{
    cat("number processed",num,"\n")
    }
}
print("all number processed sucessfully")

  factorial_recursive<-function(n)
  {
    if(n==1||n==0)
    {
      return(1)
    }
    else if(n<0)
    {
      stop("error:factorial not defined for negitive number")
    }
    else
    {
      return(n*factorial_recursive(n-1))
    }
  }
  number<-1:10
  for (num in number) {
    result<-factorial_recursive(num)
  print(paste("factorialrecursive of",num,"is:",result))
  }

  group1<-c(2,5,6,8,9,7,5)
  group2<-c(3,5,6,7,8,9,08)
  two_sample_t_test<-t.test(group1,group2,alternative="two.sided")
  print("example two sample t test ")
  print(two_sample_t_test)
  
  pre_test<-c(19,18,17,16,15)
  post_test<-c(20,20,19,19,20)
  paired_t_test<-t.test(pre_test,post_test,paired=TRUE)
  print("paired t test example")
  print(paired_t_test)
  
  one_sample_t_test<-t.test(group2,mu=5.8,alternative ="two.sided")
  print("one sample t test example")
  print(one_sample_t_test)
  
  group1<-c(2.5,6.8,9.6,7.5)
  group2<-c(5.5,6.7,8.9,10.8)
  group3<-c(1.8,4.9,5.7,6.5)
  data<-data.frame(
    values<-c(group1,group2,group3),
    groups<-factor(rep(c("group1","group2","group3"),each=4))
  )
  anova_result<-aov(values~groups,data=data)
  print("anova summary:")
  summary(anova_result)
  
 values<-1:10
 group<-c("a","a","a","b","b","b","c","c","c","a")
 mean_value_tapply<-tapply(values,group,mean)
 print("mean value of t apply")
 print(mean_value_tapply)
 
 list_values<-list(
   a<-c(1,4,5,6,8),
   b<-c(5,8,7,9),
   c<-c(8,4,7,6)
 )
 mean_value_sapply<-sapply(list_values,mean)
 print("mean values using sapply")
 print(mean_value_sapply)
 
 x<-1:10
 y<-c(4,5,6,8,7,1,5,6,8,8)
 scores<-c(78,98,78,45,35,85,45,25,30,45)
 catagories<-c("maths","english","history","biology")
 value<-c(35,25,25,20)
 plot(x,y,type ="p",xlab = "x_axis",ylab = "y_lab",col="red",main="basic plot")
 pie(value,labels = catagories,col=rainbow(length(value)),main = "pie chart")
 boxplot(scores,xlab="x-axis",col = "orange",main="box plot ")
 plot(x,y,type="b",xlab = "x_values",ylab="y-values",col="green",main = "basic plot with line chart")
 hist(value,lable=catagories,main="histogram grap",xlab = "values",breaks = 6)
 
 data(mtcars)
 head(mtcars)
 model<-lm(mpg~disp+hp+wt,data=mtcars)
 print("linear regration model")
 summary(model)
 new_data<-data.frame(disp=200,hp=100,wt=2.5)
 predicted_mpg<-predict(model,newdata=new_data)
 print("predicted mpg(disp=200,hp=100,wt=2.5:--")
 print(predicted_mpg)
 