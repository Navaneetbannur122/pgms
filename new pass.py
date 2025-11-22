import tkinter
import random


r = tkinter.Tk()
r.title("Password Generator")
r.geometry("500x300")
r.config(bg="orange")

# Function to clear messages
def update():
    t1.config(text="")
    complexmsg.config(text="")

# Weak password: upper and lower
def weakpassword(l):
    p = ""
    for i in range(l):
        ran = random.randrange(1, 3)
        if ran == 1:
            p += chr(random.randrange(65, 91))  # Uppercase
        else:
            p += chr(random.randrange(97, 123))  # Lowercase
    return p

# Moderate password: letters and digits
def moderatepassword(l):
    p = ""
    for i in range(l):
        ran = random.randrange(1, 4)
        if ran == 1:
            p += chr(random.randrange(65, 91))  # Uppercase
        elif ran == 2:
            p += chr(random.randrange(97, 123))  # Lowercase
        else:
            p += chr(random.randrange(48, 58))  # Digit
    return p

# Strong password: letters, digits, special characters
def strongpassword(l):
    chars = "!@#$%^&*()-_=+[]{}|;:,.<>?/`~" + \
            ''.join([chr(i) for i in range(48, 58)]) + \
            ''.join([chr(i) for i in range(65, 91)]) + \
            ''.join([chr(i) for i in range(97, 123)])
    p = ''.join(random.choice(chars) for _ in range(l))
    return p

# Main function triggered by button
def click():
    if length.get() == "":
        t1.config(text="# Empty bar")
        r.after(2000, update)
        return

    if length.get().isdigit():
        l = int(length.get())
        if 5 <= l <= 50:
            if complexity.get() != "None":
                if complexity.get() == "weak":
                    password = weakpassword(l)
                elif complexity.get() == "moderate":
                    password = moderatepassword(l)
                else:
                    password = strongpassword(l)

                rr = tkinter.Toplevel(r)
                rr.title("Your Password")
                rr.geometry("500x100")
                rr.config(bg="black")
                label = tkinter.Label(rr, text=password, bg="black", fg="orange",
                                      font=("Cascadia Code ExtraLight", 15, "bold", "italic"))
                label.pack(pady=20)
            else:
                complexmsg.config(text="# Specify the complexity of password")
                r.after(2000, update)
        else:
            t1.config(text="# Length should be between 5 to 50")
            r.after(2000, update)
    else:
        t1.config(text="# Length should be a number")
        r.after(2000, update)

# GUI Elements
tkinter.Label(r, text="Enter Password Length:", bg="orange", font=("Arial", 12)).pack(pady=5)
length = tkinter.Entry(r, font=("Arial", 12))
length.pack(pady=5)

t1 = tkinter.Label(r, text="", bg="orange", fg="red", font=("Arial", 10))
t1.pack()

tkinter.Label(r, text="Select Password Complexity:", bg="orange", font=("Arial", 12)).pack(pady=5)
complexity = tkinter.StringVar(value="None")
tkinter.Radiobutton(r, text="Weak", variable=complexity, value="weak", bg="orange").pack()
tkinter.Radiobutton(r, text="Moderate", variable=complexity, value="moderate", bg="orange").pack()
tkinter.Radiobutton(r, text="Strong", variable=complexity, value="strong", bg="orange").pack()

complexmsg = tkinter.Label(r, text="", bg="orange", fg="red", font=("Arial", 10))
complexmsg.pack()

tkinter.Button(r, text="Generate Password", command=click, bg="black", fg="white").pack(pady=20)

r.mainloop()