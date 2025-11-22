student<-data.frame(
  id<-1:6,
  name<-c("alice","bob","charli","nagu","naveen","devid"),
  score<-c(50,60,70,80,90,50),
  age<-c(20,21,22,20,20,21),
  gender<-c("m","m","f","f","m","m")
)
print("original data frames:")
print(student)
student$result<-ifelse(student$score >= 75,"pass","fail")
print(student$result)
high_score<-subset(student,score>75)
print(high_score)
sorted_student<-student[order(student$score)]
cat("\n summary statistics:\n")
print(summary(student))
cat("\n average score by gender:")
print(tapply(student$score,student$gender,mean))
name_score<-student[c("name","score")]
print(name_score)