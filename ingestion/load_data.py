# -*- coding: utf-8 -*-
"""
Created on Sat Dec 19 19:27:20 2026

@author: sofir
"""

import duckdb
con = duckdb.connect()

for t in ['Customers', 'OrderItems', 'Orders', 'Payments', 'Products']:
    con.execute(f"""
        CREATE OR REPLACE VIEW {t.lower()} AS
        SELECT *, 'train' AS source_split
        FROM read_csv_auto('data/Ecommerce Order Dataset/train/df_{t}.csv')
        UNION ALL BY NAME
        SELECT *, 'test' AS source_split
        FROM read_csv_auto('data/Ecommerce Order Dataset/test/df_{t}.csv')
    """)

print(con.execute("SELECT COUNT(*) FROM orders").fetchall())

def q(sql):
    return con.execute(sql).df()

