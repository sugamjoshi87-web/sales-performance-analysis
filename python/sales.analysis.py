import getpass
import mysql.connector
import pandas as pd

# Connect to MySQL
connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password=getpass.getpass("Enter MySQL password: "),
    database="learning_db"
)

# Retrieve sales data
query = """
SELECT *
FROM sales_analysis
"""

df = pd.read_sql(query, connection)

# Close database connection
connection.close()

# Convert order_date to datetime
df["order_date"] = pd.to_datetime(df["order_date"])

# Calculate revenue
df["revenue"] = df["quantity"] * df["unit_price"]

# Display updated dataset
print("\nUpdated Sales Data:")
print(df.to_string(index=False))

# Display dataset information
print("\nDataset Information:")
print(df.info())

# Display total revenue
print("\nTotal Revenue:")
print(df["revenue"].sum())



import matplotlib.pyplot as plt

# Calculate revenue by product
product_revenue = (
    df.groupby("product")["revenue"]
    .sum()
    .sort_values(ascending=False)
)

# Create bar chart
plt.figure(figsize=(10, 6))

product_revenue.plot(kind="bar")

plt.title("Revenue by Product")
plt.xlabel("Product")
plt.ylabel("Revenue (NPR)")
plt.xticks(rotation=45)
plt.tight_layout()

# Save chart
plt.savefig("reports/revenue_by_product.png", dpi=300)

# Display chart
plt.show()



# Calculate revenue by category
category_revenue = (
    df.groupby("category")["revenue"]
    .sum()
    .sort_values(ascending=False)
)

# Create pie chart
plt.figure(figsize=(8, 8))

plt.pie(
    category_revenue,
    labels=category_revenue.index,
    autopct="%1.1f%%",
    startangle=90
)

plt.title("Revenue Contribution by Category")
plt.tight_layout()

# Save chart
plt.savefig("reports/revenue_by_category.png", dpi=300)

# Display chart
plt.show()



# Calculate monthly revenue
monthly_revenue = (
    df.groupby(df["order_date"].dt.month)["revenue"]
    .sum()
)

# Convert month numbers to names
monthly_revenue.index = pd.to_datetime(
    monthly_revenue.index, format="%m"
).month_name()

# Create line chart
plt.figure(figsize=(10, 6))

plt.plot(
    monthly_revenue.index,
    monthly_revenue.values,
    marker="o",
    linewidth=2
)

plt.title("Monthly Revenue Trend")
plt.xlabel("Month")
plt.ylabel("Revenue (NPR)")
plt.grid(True)
plt.tight_layout()

# Save chart
plt.savefig("reports/monthly_revenue_trend.png", dpi=300)

# Display chart
plt.show()



# Calculate revenue by region
region_revenue = (
    df.groupby("region")["revenue"]
    .sum()
    .sort_values(ascending=False)
)

# Create horizontal bar chart
plt.figure(figsize=(9, 5))

region_revenue.plot(kind="barh")

plt.title("Revenue by Region")
plt.xlabel("Revenue (NPR)")
plt.ylabel("Region")
plt.tight_layout()

# Save chart
plt.savefig("reports/revenue_by_region.png", dpi=300)

# Display chart
plt.show()





# ==========================================
# SALES PERFORMANCE DASHBOARD
# ==========================================

fig, axes = plt.subplots(2, 2, figsize=(15, 10))

# 1. Revenue by Product
product_revenue.plot(
    kind="bar",
    ax=axes[0, 0],
    title="Revenue by Product"
)
axes[0, 0].set_xlabel("Product")
axes[0, 0].set_ylabel("Revenue (NPR)")
axes[0, 0].tick_params(axis="x", rotation=45)

# 2. Revenue by Category
category_revenue.plot(
    kind="pie",
    autopct="%1.1f%%",
    ax=axes[0, 1],
    title="Revenue by Category"
)
axes[0, 1].set_ylabel("")

# 3. Monthly Revenue
axes[1, 0].plot(
    monthly_revenue.index,
    monthly_revenue.values,
    marker="o"
)
axes[1, 0].set_title("Monthly Revenue Trend")
axes[1, 0].set_xlabel("Month")
axes[1, 0].set_ylabel("Revenue (NPR)")
axes[1, 0].grid(True)

# 4. Revenue by Region
region_revenue.plot(
    kind="barh",
    ax=axes[1, 1],
    title="Revenue by Region"
)
axes[1, 1].set_xlabel("Revenue (NPR)")
axes[1, 1].set_ylabel("Region")

# Dashboard title
fig.suptitle(
    "SALES PERFORMANCE DASHBOARD",
    fontsize=18,
    fontweight="bold"
)

plt.tight_layout()

# Save dashboard
plt.savefig(
    "reports/sales_performance_dashboard.png",
    dpi=300,
    bbox_inches="tight"
)

plt.show()
