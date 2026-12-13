import pandas as pd
import matplotlib.pyplot as plt

# 1. Data load karo
dataset = pd.read_csv('../data/ecommerce_churn_cleaned.csv')

# 2. City tier ke hisaab se churn percentage nikalo
tier_churn = (dataset.groupby('city_tier')['churn'].mean() * 100).sort_values(ascending=False)

# 3. Bar chart banao
plt.figure(figsize=(7,4))
plt.bar(['Tier 1', 'Tier 2', 'Tier 3'], tier_churn.values, color=['#3498db', '#f39c12', '#e74c3c'])
plt.title('Churn Rate (%) by City Tier')
plt.ylabel('Churn Rate (%)')

# 4. Graph ko save karo aur screen par dikhao
plt.tight_layout()
#plt.savefig('03_churn_by_city_tier.png')
plt.show()