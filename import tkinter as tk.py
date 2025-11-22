import tkinter as tk
from tkinter import ttk, messagebox
import sqlite3 as sql

def add_task():
    task_string = task_field.get()
    if len(task_string) == 0:
        messagebox.showinfo('Error', 'Field is Empty.')
    else:
        tasks.append(task_string)
        the_cursor.execute('INSERT INTO tasks VALUES (?)', (task_string,))
        the_connection.commit()
        list_update()
        task_field.delete(0, 'end')

def list_update():
    clear_list()
    for task in tasks:
        task_listbox.insert('end', task)

def delete_task():
    try:
        the_value = task_listbox.get(task_listbox.curselection())
        if the_value in tasks:
            tasks.remove(the_value)
            list_update()
            the_cursor.execute('DELETE FROM tasks WHERE title = ?', (the_value,))
            the_connection.commit()
    except:
        messagebox.showinfo('Error', 'No Task Selected. Cannot Delete.')

def delete_all_tasks():
    message_box = messagebox.askyesno('Delete All', 'Are you sure?')
    if message_box:
        while len(tasks) != 0:
            tasks.pop()
        the_cursor.execute('DELETE FROM tasks')
        the_connection.commit()
        list_update()

def clear_list():
    task_listbox.delete(0, 'end')

def close():
    guiWindow.destroy()

def retrieve_database():
    while len(tasks) != 0:
        tasks.pop()
    for row in the_cursor.execute('SELECT title FROM tasks'):
        tasks.append(row[0])

if __name__ == "__main__":
    guiWindow = tk.Tk()
    guiWindow.title("To-Do List Manager - ARSHAD")
    guiWindow.geometry("500x450+750+250")
    guiWindow.resizable(0, 0)
    guiWindow.configure(bg="#FAEBD7")

    the_connection = sql.connect('listOfTasks.db')
    the_cursor = the_connection.cursor()
    the_cursor.execute('CREATE TABLE IF NOT EXISTS tasks (title TEXT)')

    tasks = []

    # Frames
    header_frame = tk.Frame(guiWindow, bg="dark orange")
    functions_frame = tk.Frame(guiWindow, bg="dark orange")
    listbox_frame = tk.Frame(guiWindow, bg="dark orange")

    header_frame.pack(fill="both")
    functions_frame.pack(side="left", expand=True, fill="both")
    listbox_frame.pack(side="right", expand=True, fill="both")

    # Header
    header_label = ttk.Label(
        header_frame,
        text="To-Do List",
        font=("Alice", 30, "bold"),
        background="dark orange",
        foreground="#FFFFFF"
    )
    header_label.pack(padx=10, pady=10)

    # Task input
    task_label = ttk.Label(
        functions_frame,
        text="Enter the Task:",
        font=("Alice", 11, "bold"),
        background="dark orange",
        foreground="#FFFFFF"
    )
    task_label.place(x=30, y=40)

    task_field = tk.Entry(
        functions_frame,
        font=("Consolas", 12),
        width=18,
        bg="white",
        fg="black"
    )
    task_field.place(x=30, y=80)

    # Buttons
    add_button = ttk.Button(functions_frame, text="Add Task", width=24, command=add_task)
    del_button = ttk.Button(functions_frame, text="Delete Task", width=24, command=delete_task)
    del_all_button = ttk.Button(functions_frame, text="Delete All Tasks", width=24, command=delete_all_tasks)
    exit_button = ttk.Button(functions_frame, text="Exit", width=24, command=close)

    add_button.place(x=30, y=120)
    del_button.place(x=30, y=160)
    del_all_button.place(x=30, y=200)
    exit_button.place(x=30, y=240)

    # Task List
        # Task Listbox
    task_listbox = tk.Listbox(
        listbox_frame,
        width=26,
        height=13,
        selectmode='SINGLE',
        background="#FFFFFF",
        foreground="#000000",
        selectbackground="#CD853F",
        selectforeground="#FFFFFF"
    )
    task_listbox.place(x=10, y=20)

    # Initialize
    retrieve_database()
    list_update()
    guiWindow.mainloop()

    the_connection.commit()
    the_cursor.close()

