factorial_recursive<-function(n)
{
  if(n==0||n==1)
  {
    return(1)
  }
  else if(n<0)
  {
    stop("error:not defined for negetibve number")
  }
  else
  {
    return(n*factorial_recursive(n-1))
  }
}
number<-10
result<-factorial_recursive(number)
print(paste("factorial of ",number,"is:",result))