import tkinter
import random

r=tkinter.Tk()
r.title("Password Generator")
r.geometry("500x300")
r.config(bg="orange")

                                   # function to delay #
def update():                                   
    t1.config(text="")
    complexmsg.config(text="")

                                    # function to generate easy password, combination of uppercase and lowercase letters #
def weakpassword(l):
    p=""
    for i in range(l):
        ran=random.randrange(1,3)
        #print(ran)
        if ran==1:                                     # random uppercase
            p+=chr(random.randrange(65,91))
        else:                                          # random lowercase
            p+=chr(random.randrange(97,123))
    return p                                           # return password

                               # function to generate normal password, combination of uppercase and lowercase letters with number 0-9 #
def moderatepassword(l):
    print("Y")