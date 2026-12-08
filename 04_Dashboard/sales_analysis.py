import pandas as pd

# Load datasets
accounts = pd.read_csv("../01_Data/accounts.csv")
sales = pd.read_csv("../01_Data/sales_pipeline.csv")
teams = pd.read_csv("../01_Data/sales_teams.csv")

# Total Revenue
total_revenue = sales["close_value"].sum()

# Total Opportunities
total_opportunities = len(sales)

# Average Deal Value
avg_deal_value = sales["close_value"].mean()

print("Total Revenue:", total_revenue)
print("Total Opportunities:", total_opportunities)
print("Average Deal Value:", avg_deal_value)

# Revenue by Sales Agent
agent_revenue = sales.groupby("sales_agent")["close_value"].sum()
print("\nTop Sales Agents")
print(agent_revenue.sort_values(ascending=False).head(10))