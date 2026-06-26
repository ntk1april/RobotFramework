import sqlite3

def check_sqlite_db(db_path):
    try:
        conn = sqlite3.connect(db_path)
        cursor = conn.cursor()
        
        # Get all tables
        cursor.execute("SELECT name FROM sqlite_master WHERE type='table'")
        tables = cursor.fetchall()
        print(f"Tables in {db_path}: {tables}")
        
        # Display all data from each table
        for table in tables:
            table_name = table[0]
            print(f"\n--- Data in table '{table_name}' ---")
            cursor.execute(f"SELECT * FROM {table_name}")
            rows = cursor.fetchall()
            
            # Get column names
            cursor.execute(f"PRAGMA table_info({table_name})")
            columns = cursor.fetchall()
            column_names = [column[1] for column in columns]
            print("Columns:", column_names)
            
            # Print all rows
            for row in rows:
                print(row)
        
        conn.close()
    except sqlite3.Error as e:
        print(f"Error opening {db_path}: {e}")

check_sqlite_db("db/demo.db")