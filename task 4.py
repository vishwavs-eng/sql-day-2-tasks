import psycopg2

conn = psycopg2.connect(
    dbname="your_db",
    user="postgres",
    password="your_password",
    host="localhost"
)
cur = conn.cursor()

# UNSAFE - f-string version - IDHA USE PANNA KUDADHU!
def get_orders_unsafe(customer_id):
    query = f"SELECT * FROM big_orders WHERE customer_id = {customer_id}"
    cur.execute(query)
    return cur.fetchall()

# SAFE - Parameterised version - IDHA THAAN USE PANNANUM!
def get_orders(customer_id):
    cur.execute("SELECT * FROM big_orders WHERE customer_id = %s", (customer_id,))
    return cur.fetchall()

# Test pannu
print("Unsafe with '1 OR 1=1':", len(get_orders_unsafe("1 OR 1=1"))) # ALL rows varum - 200000!
print("Safe with '1 OR 1=1':", len(get_orders("1 OR 1=1"))) # 0 rows varum - Safe!

cur.close()
conn.close()
