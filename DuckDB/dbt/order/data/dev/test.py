import duckdb

conn = duckdb.connect('db')

df = conn.execute("SHOW TABLES").df()

print(df)