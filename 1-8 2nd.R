#program 1
x<-c(2,5,-8,9,-7,4,-7)
y<-c(7,5,-8,-9,-4,0,8)
result_x<-ifelse(x>0,"positive","non-positive")
result_y<-ifelse(y>0,"positive","non-positive")
print("result of x vector:")
print(result_x)
print("result of y vector:")
print(result_y)

#grogram 2
number<-c(7,8,6,5,4,8,+9)
for(num in number)
{
  if(num<0)
  {
    stop("error:negitive number encountered")
  }
  else
  {
    print(paste("number processed sucessfully:",num))
  }
}
  print("all number processed sucessfully")
  
  #program 3
  
  factorial_recursive<-function(n)
  {
    if(n==1||n==0)
    {
      return(1)
    }
    else if(n<0)
    {
     stop("error:factorial is not defined fornegitive number ")
      
    }
    else
    {
     return(n*factorial_recursive(n-1)) 
    }
  }
  number<-1:10
  for(num in number)
    {
  result<-factorial_recursive(num)
  print(paste("factorial of ",num,"is",result))
  }
  
  #progarm 4
  group1<-c(2,5,9,7,5,3)
  group2<-c(1,3,9,7,1,3)
  two_sample_t_test<-t.test(group1,group2,alternative="two.sided")
  print("two sample t test")
  print(two_sample_t_test)
  
  pre_test<-c(19,18,17,19,18)
  post_test<-c(20,19,19,20,19)
  paired_t_test<-t.test(pre_test,post_test,paired=TRUE)
  print("paired t test")
  print(paired_t_test)
  
  one_sample_t_test<-t.test(group1,alternative="two.sided")
  print("one sample t test")
  print(one_sample_t_test)
  
  #program 5
  group1<-c(2,5,9,7,5,3)
  group2<-c(1,3,9,7,1,3)
  group3<-c(4,5,8,7,6,9)
  data<-data.frame(
    values=c(group1,group2,group3),
    groups=factor(rep(c(group1,group2,group3),each=5))
    
  )
  anova_result<-aov(values~groups,data=data)
  print("anova summary:")
  summary(anova_result)
  
  #program 6
  group<-c(4,5,8,9,6,7,8,5,13,14)
  values<-c("a","a","b","b","c","c","a","b","c","c")
  mean_value_t_apply<-tapply(group,values,mean)
  print("mean value of t apply :")
    print(mean_value_t_apply)
  list_values<-list(
    a<-c(4,5,6,7,9),
    b<-c(8,9,7,8,9),
    c<-c(7,9,6,5,41)
  )
  mean_value_s_apply<-sapply(list_values, mean)
  print("mean value of s apply:")
  print(mean_value_s_apply)
  
#program 7
  x<-1:10
  y<-c(2,5,6,8,7,9,5,6,5,8)
  scores<-c(45,65,25,85,58,85,65,88,78,98)
  catagories<-c("maths","biology","history","chemistry")
  values<-c(35,25,25,20)
  plot(x,y,type = "p",col="red",xlab = "x_axis",ylab = "y_axis",main =" 01 basic plot")
  pie(values,labels = catagories,col=rainbow(length(values)),main ="2 pie chart")
  plot(x,y,type = "b",col="blue",main = "3 basic plot with line chart",xlab = "x_axis",ylab = "y_axis")
  boxplot(scores,col="orange",xlab="x_axis",main="4 box plot")
  hist(scores, col = "skyblue", main = "5 Histogram of Scores", xlab = "Scores", breaks = 5) 
  x1<-rnorm(50,mean=5)
  y1<-rnorm(50,mean=5)
  plot(x1,y1,main="6 scotterplot graphh",xlab="xAxis",ylab="yaxis")
  
  data(mtcars)
  head(mtcars)
  model<-lm(mpg~disp+hp+wt,data=mtcars)
  print("linear regration model:")
  print("summary model")
  summary(model)
  new_data<-data.frame(disp=200,hp=100,wt=2.5)
  predicted_mpg<-predict(model,newdata=new_data)
  print("predicted mpg")
  print(predicted_mpg)
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  