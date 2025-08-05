import duckdb

conn = duckdb.connect()

conn.execute("""
    SELECT * FROM "data/transaction.json"
""").df()


df = conn.execute("""
        CREATE TABLE customer AS (
        SELECT * FROM "data/customer.parquet"
        )
""").df()
print(df.head())

conn.execute("""
    CREATE TABLE product AS (
        SELECT *
        FROM "data/product.csv" 
    )
""")

conn.execute("""
    CREATE TABLE transaction AS (
        SELECT *
        FROM "data/transaction.json" 
    )
""")

conn.execute("DESCRIBE transaction").df()

conn.execute("""
    SELECT count(product_id) as number_of_products
    FROM transaction
    WHERE "customer_id" = 'd247cea0-ae9a-42cf-8993-d3aed25df3df'
""").df()

conn.execute("""
    SELECT * EXCLUDE (id, delivery_address)
    FROM customer
    LIMIT 5
""").df()

conn.execute("""
    SELECT id, categories, AVG(price)
    FROM product
    GROUP BY ALL
""").df()