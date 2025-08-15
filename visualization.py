import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Sample Data Loading
redemptions_df = pd.read_csv('offer_redemptions.csv')
offers_df = pd.read_csv('offers.csv')
users_df = pd.read_csv('users.csv')

# Merge for Analysis
merged_df = redemptions_df.merge(users_df, on='user_id').merge(offers_df, on='offer_id')

# Top Redeemed Offers Chart
top_offers = merged_df['description'].value_counts().head(10)
plt.figure(figsize=(10,5))
sns.barplot(x=top_offers.values, y=top_offers.index, palette='viridis')
plt.title('Top 10 Most Redeemed Offers')
plt.xlabel('Number of Redemptions')
plt.ylabel('Offer')
plt.tight_layout()
plt.show()

# City-wise Redemption Heatmap
city_redemptions = merged_df.groupby('city')['offer_id'].count().reset_index()
plt.figure(figsize=(8,5))
sns.barplot(data=city_redemptions, x='city', y='offer_id', palette='coolwarm')
plt.title('City-wise Offer Redemptions')
plt.xticks(rotation=45)
plt.tight_layout()
plt.show()

# ROI Analysis Scatter Plot
roi_df = merged_df.groupby('offer_id').agg(
    total_cashback=('cashback_amount','sum'),
    total_spend=('amount','sum')
).reset_index()
roi_df['ROI'] = (roi_df['total_spend'] - roi_df['total_cashback']) / roi_df['total_cashback']
plt.figure(figsize=(8,5))
sns.scatterplot(data=roi_df, x='total_cashback', y='ROI', hue='ROI', palette='coolwarm')
plt.title('ROI vs Cashback Spend')
plt.xlabel('Total Cashback Spend')
plt.ylabel('ROI')
plt.tight_layout()
plt.show()