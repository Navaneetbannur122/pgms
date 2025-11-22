from termcolor import colored

class FormatInput:
    def __init__(self):
        self.expression = input(colored("Enter expression in pattern 'num_1 operator num_2': ", "cyan"))

    def format_exp(self):
        exp = self.expression.strip().split(" ")
        if len(exp) != 3:
            print(colored("Invalid format! Please use 'num_1 operator num_2'", 'red'))
            return None
        try:
            val1 = float(exp[0])
            oper = exp[1]
            val2 = float(exp[2])
            return val1, val2, oper
        except ValueError:
            print(colored("Got anything other than numbers!", 'red'))
            return None

class Calculator:
    def __init__(self, in_num1, in_num2, op_choice):
        self.num1 = in_num1
        self.num2 = in_num2
        self.choice = op_choice

    def add(self):
        return self.num1 + self.num2

    def subtract(self):
        return self.num1 - self.num2

    def multiply(self):
        return self.num1 * self.num2

    def divide(self):
        try:
            return self.num1 / self.num2
        except ZeroDivisionError:
            return colored("Division by Zero not possible!", "yellow")

    def operation(self):
        if self.choice == '+':
            return self.add()
        elif self.choice == '-':
            return self.subtract()
        elif self.choice in ('*', 'x'):
            return self.multiply()
        elif self.choice == '/':
            return self.divide()
        else:
            return colored("Invalid operator choice!", "red")

if __name__ == '__main__':
    while True:
        user_input = FormatInput()
        formatted = user_input.format_exp()
        if formatted:
            num1, num2, op = formatted
            print(colored(f"First Number = {num1}\nOperator = {op}\nSecond Number = {num2}", "magenta"))
            calc = Calculator(num1, num2, op)
            result = calc.operation()
            print(colored(f"{num1} {op} {num2} = {result}", "blue"))
        in_end = input("Do you want to continue calculation (Y/y): ")
        if in_end.lower() != 'y':
            print(colored("Exiting calculator. Goodbye!", "green"))
            break