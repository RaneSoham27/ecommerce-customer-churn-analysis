import pandas as pd

dataset = pd.read_csv('../data/ecommerce_churn_cleaned.csv')

print("total row and columns:", dataset.shape)
print(dataset.head())