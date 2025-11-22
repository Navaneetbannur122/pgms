group1<-c(1.1,1.2,1.3,12.4,9.5)
group2<-c(2.1,2.2,2.3,21.4,12.5)
group3<-c(3.1,3.2,3.3,13.4,23.5)
data<-data.frame(
  values=c(group1,group2,group3),
  group=factor(rep(c("group1","group2","group3"),each=5))
)
anova_result=aov(values~group,data=data)
print("anova summary")
print(anova_result)