# -*- coding: utf-8 -*-
"""
Created on Sun Jul 19 12:09:16 2026

@author: jdhod
"""
#   Simple load csv and create postgreSQL code for creating matching tables. 
#   Super lazy mode: Just copy output from command window. Will update to save .sql file later.
import pandas as pd
#   Read in CSV
df= pd.read_csv(r"ENTER DIRECTORY TO NONPROFITS CSV") #  Directory and filename for .csv files


print("CREATE TABLE staging_nonprofits (")

for col in df.columns:
    print(f'     "{col}" TEXT,')

print(");")


##  Financials
df= pd.read_csv(r"ENTER DIRECTORY TO FINANCIAL CSV") #  Directory and filename for .csv files.


print("CREATE TABLE staging_financials (")

for col in df.columns:
    print(f'     "{col}" TEXT,')

print(");")