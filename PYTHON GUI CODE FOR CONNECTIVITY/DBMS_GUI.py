import tkinter as tk
from tkinter import messagebox, ttk
import mysql.connector

# ================== COLORS / THEME ==================
PRIMARY = "#2563eb"      # Indigo-600
PRIMARY_DARK = "#1e40af" # Indigo-800
ACCENT = "#0ea5e9"       # Cyan-500
BG = "#f9fafb"           # Light gray
CARD_BG = "#ffffff"      # White cards
TEXT_PRIMARY = "#111827"  # Slate-900
MUTED = "#6b7280"        # Gray-500
ZEBRA_EVEN = "#ffffff"
ZEBRA_ODD = "#f3f4f6"
SELECTED_BG = "#dbeafe"

# ------------------ Database Connection ------------------
def connect_db():
    try:
        conn = mysql.connector.connect(
            host="localhost",
            user="root",
            password="IGNITER1111",
            database="Hospital"
        )
        return conn
    except mysql.connector.Error as err:
        messagebox.showerror("Database Error", f"Error: {err}")
        return None

# ------------------ Style & UI Helpers ------------------
def center_window(win: tk.Tk, width: int, height: int):
    win.update_idletasks()
    x = (win.winfo_screenwidth() // 2) - (width // 2)
    y = (win.winfo_screenheight() // 2) - (height // 2)
    win.geometry(f"{width}x{height}+{x}+{y}")


def apply_styles(root: tk.Tk):
    root.configure(bg=BG)
    style = ttk.Style()
    style.theme_use("clam")

    style.configure("Accent.TButton",
                    font=("Segoe UI", 10, "bold"),
                    padding=6,
                    background=PRIMARY,
                    foreground="white",
                    borderwidth=0)
    style.map("Accent.TButton",
              background=[("active", PRIMARY_DARK)])

    style.configure("Card.TLabelframe",
                    background=CARD_BG,
                    relief="flat")
    style.configure("Card.TLabelframe.Label",
                    font=("Segoe UI", 10, "bold"),
                    foreground=PRIMARY,
                    background=CARD_BG)

    style.configure("Custom.Treeview",
                    font=("Segoe UI", 9),
                    rowheight=22,
                    background="white",
                    fieldbackground="white",
                    foreground=TEXT_PRIMARY)
    style.map("Custom.Treeview",
              background=[("selected", SELECTED_BG)])
    style.configure("Custom.Treeview.Heading",
                    font=("Segoe UI", 9, "bold"),
                    background=PRIMARY,
                    foreground="white")


class HoverButton(ttk.Button):
    def __init__(self, master=None, **kw):
        super().__init__(master=master, style="Accent.TButton", **kw)

# ------------------ Tree Utilities ------------------
def _tree_add_scrollbars(parent, tree):
    vsb = ttk.Scrollbar(parent, orient="vertical", command=tree.yview)
    hsb = ttk.Scrollbar(parent, orient="horizontal", command=tree.xview)
    tree.configure(yscrollcommand=vsb.set, xscrollcommand=hsb.set)
    tree.grid(row=0, column=0, sticky="nsew")
    vsb.grid(row=0, column=1, sticky="ns")
    hsb.grid(row=1, column=0, sticky="ew")
    parent.rowconfigure(0, weight=1)
    parent.columnconfigure(0, weight=1)

# ------------------ View Records ------------------
def view_table(table_name):
    conn = connect_db()
    if conn is None:
        return
    cursor = conn.cursor()
    try:
        cursor.execute(f"SELECT * FROM {table_name}")
        rows = cursor.fetchall()
        columns = [desc[0] for desc in cursor.description]

        win = tk.Toplevel(root)
        win.title(f"{table_name} Records")
        win.configure(bg=BG)
        center_window(win, 880, 500)

        card = tk.Frame(win, bg=CARD_BG, bd=1, relief="solid")
        card.pack(fill="both", expand=True, padx=12, pady=12)

        wrap = tk.Frame(card, bg=CARD_BG)
        wrap.pack(fill="both", expand=True, padx=6, pady=6)

        tree = ttk.Treeview(wrap, columns=columns, show="headings", style="Custom.Treeview")
        for col in columns:
            tree.heading(col, text=col)
            tree.column(col, width=120, anchor="center")
        for idx, row in enumerate(rows):
            tag = "even" if idx % 2 == 0 else "odd"
            tree.insert("", tk.END, values=row, tags=(tag,))
        tree.tag_configure("even", background=ZEBRA_EVEN)
        tree.tag_configure("odd", background=ZEBRA_ODD)

        _tree_add_scrollbars(wrap, tree)
    except mysql.connector.Error as err:
        messagebox.showerror("Error", f"Error: {err}")
    finally:
        cursor.close()
        conn.close()

# ------------------ Delete Record ------------------
def delete_generic(table_name, id_column):
    def delete_record():
        record_id = entry_id.get().strip()
        if not record_id:
            messagebox.showwarning("Input Error", "Please enter an ID.")
            return
        conn = connect_db()
        if conn is None:
            return
        cursor = conn.cursor()
        try:
            cursor.execute(f"DELETE FROM {table_name} WHERE {id_column} = %s", (record_id,))
            conn.commit()
            if cursor.rowcount > 0:
                messagebox.showinfo("Success", f"Record deleted from {table_name}.")
                win.destroy()
            else:
                messagebox.showinfo("Info", f"No record found with ID {record_id}.")
        except mysql.connector.Error as err:
            messagebox.showerror("Error", f"Error: {err}")
        finally:
            cursor.close()
            conn.close()

    win = tk.Toplevel(root)
    win.title(f"Delete from {table_name}")
    win.configure(bg=BG)
    center_window(win, 380, 200)

    tk.Label(win, text=f"Enter {id_column} to delete:", font=("Segoe UI", 10, "bold"), bg=BG, fg=TEXT_PRIMARY).pack(pady=6)
    entry_id = ttk.Entry(win, font=("Segoe UI", 10))
    entry_id.pack(pady=6)
    HoverButton(win, text="Delete", command=delete_record).pack(pady=10)

# ------------------ Add Record ------------------
def add_window(table_name, columns):
    win = tk.Toplevel(root)
    win.title(f"Add to {table_name}")
    win.configure(bg=BG)
    center_window(win, 500, 600)

    card = tk.Frame(win, bg=CARD_BG, bd=1, relief="solid")
    card.pack(fill="both", expand=True, padx=12, pady=12)

    entries = {}
    for col in columns:
        tk.Label(card, text=col, font=("Segoe UI", 9, "bold"), bg=CARD_BG, fg=TEXT_PRIMARY).pack(pady=3)
        ent = ttk.Entry(card, font=("Segoe UI", 9))
        ent.pack(pady=3)
        entries[col] = ent

    def save_record():
        values = [entries[col].get() for col in columns]
        if any(v.strip() == "" for v in values):
            messagebox.showwarning("Input Error", "All fields are required.")
            return
        conn = connect_db()
        if conn is None:
            return
        cursor = conn.cursor()
        try:
            placeholders = ", ".join(["%s"] * len(columns))
            cursor.execute(f"INSERT INTO {table_name} ({', '.join(columns)}) VALUES ({placeholders})", values)
            conn.commit()
            messagebox.showinfo("Success", f"Record added to {table_name}.")
            win.destroy()
        except mysql.connector.Error as err:
            messagebox.showerror("Error", f"Error: {err}")
        finally:
            cursor.close()
            conn.close()

    HoverButton(card, text="Save", command=save_record).pack(pady=12)

# ------------------ Add Functions ------------------
def add_doctor():
    add_window("Doctor", ["doctor_name", "specialty", "availability", "salary"])

def add_room():
    add_window("Room", ["room_number", "room_type", "charges_per_day", "is_occupied"])

def add_patient():
    add_window("Patient", ["patient_name", "age", "gender", "diagnosis", "admission_date", "contact_number", "address", "room_number", "doctor_id"])

def add_appointment():
    add_window("Appointment", ["patient_id", "doctor_id", "appointment_date", "status"])

def add_bills():
    add_window("Bills", ["patient_id", "appointment_id", "amount", "billing_date", "payment_status", "payment_method"])

def add_test_report():
    add_window("Test_Report", ["patient_id", "doctor_id", "test_type", "test_date", "result"])

def add_appointment_log():
    add_window("Appointment_Log", ["deleted_id"])

# ------------------ Table Info ------------------
TABLE_INFO = {
    "Doctor": ("doctor_id", add_doctor),
    "Room": ("room_number", add_room),
    "Patient": ("patient_id", add_patient),
    "Appointment": ("app_id", add_appointment),
    "Bills": ("bill_id", add_bills),
    "Test_Report": ("report_id", add_test_report),
    "Appointment_Log": ("log_id", add_appointment_log)
}

# ------------------ Main GUI ------------------
root = tk.Tk()
root.title("Hospital Management System")
center_window(root, 920, 720)
apply_styles(root)

container = tk.Frame(root, bg=BG)
container.place(relx=0.5, rely=0.5, anchor="center")

title = tk.Label(container, text="Hospital Management System", font=("Segoe UI", 16, "bold"), fg=PRIMARY, bg=BG)
title.pack(pady=(10, 4))

main_buttons_frame = tk.Frame(container, bg=BG)
main_buttons_frame.pack(pady=6)

for idx, (table, (idcol, add_func)) in enumerate(TABLE_INFO.items()):
    lf = ttk.LabelFrame(main_buttons_frame, text=table, style="Card.TLabelframe", padding=6)
    lf.grid(row=idx, column=0, padx=8, pady=4, sticky="ew")
    row = tk.Frame(lf, bg=CARD_BG)
    row.grid(row=0, column=0)
    HoverButton(row, text=f"View {table}", width=16, command=lambda t=table: view_table(t)).grid(row=0, column=0, padx=4, pady=2)
    HoverButton(row, text=f"Add {table}", width=16, command=add_func).grid(row=0, column=1, padx=4, pady=2)
    HoverButton(row, text=f"Delete {table}", width=16, command=lambda t=table, ic=idcol: delete_generic(t, ic)).grid(row=0, column=2, padx=4, pady=2)

# tk.Label(container, text="Tip: Date → YYYY-MM-DD, Time → HH:MM:SS", fg=MUTED, bg=BG, font=("Segoe UI", 9, "italic")).pack(pady=6)

root.mainloop()
