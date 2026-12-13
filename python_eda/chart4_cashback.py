import pandas as pd
import matplotlib.pyplot as plt

# 1. Data load karo
dataset = pd.read_csv('../data/ecommerce_churn_cleaned.csv')

# 2. Retained (0) vs Churned (1) ka average cashback nikalo
avg_cashback = dataset.groupby('churn')['cashback_amount'].mean()

# 3. Bar chart banao
plt.figure(figsize=(7,4))
plt.bar(['Retained (0)', 'Churned (1)'], avg_cashback.values, color=['#2ecc71', '#e74c3c'])
plt.title('Average Cashback Amount: Retained vs Churned')
plt.ylabel('Average Cashback ($)')

# 4. Graph ko save karo aur screen par dikhao
plt.tight_layout()
plt.savefig('04_average_cashback_retained_churned.png')
plt.show()