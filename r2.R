number<-c(9,90,900,89,-90)
for(num in number)
{
  if(num<0)
  {
    stop("number is lessthen zeroo:",num)
  }
  else
  {
    print(paste("number processed:",num))
  }
}
print("all number processed sucessfully")