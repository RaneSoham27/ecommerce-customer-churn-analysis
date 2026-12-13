import pandas as pd
import matplotlib.pyplot as plt

# 1. Data load karo
dataset = pd.read_csv('../data/ecommerce_churn_cleaned.csv')

# 2. Product category ke hisaab se churn percentage nikalo
cat_churn = (dataset.groupby('preferred_order_cat')['churn'].mean() * 100).sort_values(ascending=False)

# 3. Bar chart banao
plt.figure(figsize=(8,4))
plt.bar(cat_churn.index, cat_churn.values, color='orange')
plt.title('Churn Rate (%) by Product Category')
plt.ylabel('Churn Rate (%)')
plt.xticks(rotation=15)

# 4. Graph ko save karo aur screen par dikhao
plt.tight_layout()
plt.savefig('02_churn_by_category.png')
plt.show()