import pandas as pd
import matplotlib.pyplot as plt

# 1. Data load karo
dataset = pd.read_csv('../data/ecommerce_churn_cleaned.csv')

# 2. Complaint ke hisaab se churn percentage nikalo
churn_pct = dataset.groupby('complain')['churn'].mean() * 100

# 3. Bar chart banao
plt.bar(['No complaint', 'complaint'], churn_pct.values, color=['green', 'red'])
plt.title('Churn Rate (%) by Customer Complaint')
plt.ylabel('Churn Rate (%)')

# 4. Graph ko image file mein save karo

plt.savefig('01_churn_by_complaint.png')
plt.show()
# 4. Graph ko image file mein save karo
