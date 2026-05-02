# -*- coding: utf-8 -*-
"""
Created on Sat Apr 25 18:49:52 2026

@author: saja
"""

import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns

# -------------------------------------------------
# 1. load data
# -------------------------------------------------
file_path = r"C:/Users/saja/OneDrive/Desktop/Power data/New folder/IEX_Weather_final.xlsx"
df = pd.read_excel(file_path)

print("data loaded successfully")


# 2. basic structure

print("\nfirst 5 rows")
print(df.head())

print("\nlast 5 rows")
print(df.tail())

print("\nshape of data")
print(df.shape)

print("\ncolumn names")
print(df.columns.tolist())

print("\ndata types")
print(df.dtypes)


# 3. convert date/time columns

if "Date" in df.columns:
    df["Date"] = pd.to_datetime(df["Date"], errors="coerce")

if "time" in df.columns:
    df["time"] = pd.to_datetime(df["time"], errors="coerce")

print("\ninfo")
print(df.info())


# 4. missing values

null_df = pd.DataFrame({
    "column_name": df.columns,
    "null_count": df.isnull().sum().values,
    "null_percent": (df.isnull().sum().values / len(df)) * 100
})

print("\nmissing values")
print(null_df)


# 5. duplicate rows

print("\nduplicate rows =", df.duplicated().sum())


# 6. separate numeric and non-numeric columns

numeric_df = df.select_dtypes(include=np.number)
categorical_df = df.select_dtypes(exclude=np.number)

print("\nnumeric columns")
print(numeric_df.columns.tolist())

print("\nnon numeric columns")
print(categorical_df.columns.tolist())


# 7. summary statistics for all numeric columns

summary_df = pd.DataFrame({
    "column_name": numeric_df.columns,
    "count": numeric_df.count().values,
    "mean": numeric_df.mean().values,
    "median": numeric_df.median().values,
    "mode": numeric_df.mode().iloc[0].values,
    "min": numeric_df.min().values,
    "max": numeric_df.max().values,
    "variance": numeric_df.var().values,
    "std_deviation": numeric_df.std().values,
    "range": (numeric_df.max() - numeric_df.min()).values,
    "skewness": numeric_df.skew().values,
    "kurtosis": numeric_df.kurt().values
})

print("\nsummary statistics")
print(summary_df)


# 8. date/time checks

if "Date" in df.columns:
    print("\nminimum date =", df["Date"].min())
    print("maximum date =", df["Date"].max())
    print("unique dates =", df["Date"].nunique())

if "Hour" in df.columns:
    print("\nunique hours =", df["Hour"].nunique())



# 9. main market columns analysis

market_cols = [
    "Purchase Bid (MW)",
    "Sell Bid (MW)",
    "MCV (MW)",
    "Final Scheduled Volume (MW)",
    "MCP (Rs/MWh) *" ]

market_cols = [col for col in market_cols if col in df.columns]

market_summary = df[market_cols].describe().T
print("\nmarket columns summary")
print(market_summary)

# 
# 10. check if MCV and Final Scheduled Volume are same

if "MCV (MW)" in df.columns and "Final Scheduled Volume (MW)" in df.columns:
    same_rows = (df["MCV (MW)"] == df["Final Scheduled Volume (MW)"]).sum()
    different_rows = (df["MCV (MW)"] != df["Final Scheduled Volume (MW)"]).sum()

    print("\nMCV and Final Scheduled Volume comparison")
    print("same rows =", same_rows)
    print("different rows =", different_rows)
    


# 11. weather columns by location

locations = [
    "Mundra", "RamaGundem", "Vindhyachal", "Bhadla", "Akaltara",
    "Khavda", "Muppandal", "Srisailam", "Tehri", "Blr",
    "Chn", "Delhi", "Hyd", "Mumbai"
]

weather_summary_list = []

for loc in locations:
    temp_col = f"{loc}_temperature_2m (°C)"
    hum_col = f"{loc}_relative_humidity_2m (%)"
    cloud_col = f"{loc}_cloud_cover (%)"
    wind_col = f"{loc}_wind_speed_10m (km/h)"
    rad_col = f"{loc}_shortwave_radiation (W/m²)"

    for col in [temp_col, hum_col, cloud_col, wind_col, rad_col]:
        if col in df.columns:
            weather_summary_list.append({
                "column_name": col,
                "mean": df[col].mean(),
                "median": df[col].median(),
                "min": df[col].min(),
                "max": df[col].max(),
                "variance": df[col].var(),
                "std_deviation": df[col].std(),
                "skewness": df[col].skew(),
                "kurtosis": df[col].kurt()
            })

weather_summary_df = pd.DataFrame(weather_summary_list)

print("\nweather columns summary")
print(weather_summary_df)


# 12. correlation matrix

correlation_df = numeric_df.corr()

print("\ncorrelation matrix")
print(correlation_df)


# 13. outlier check using IQR

outlier_list = []

for col in numeric_df.columns:
    q1 = numeric_df[col].quantile(0.25)
    q3 = numeric_df[col].quantile(0.75)
    iqr = q3 - q1

    lower_limit = q1 - 1.5 * iqr
    upper_limit = q3 + 1.5 * iqr

    outlier_count = ((numeric_df[col] < lower_limit) | (numeric_df[col] > upper_limit)).sum()

    outlier_list.append({
        "column_name": col,
        "Q1": q1,
        "Q3": q3,
        "IQR": iqr,
        "lower_limit": lower_limit,
        "upper_limit": upper_limit,
        "outlier_count": outlier_count
    })

outlier_df = pd.DataFrame(outlier_list)

print("\noutlier summary")
print(outlier_df)


# 14. hourly and daily market analysis

if "Hour" in df.columns and len(market_cols) > 0:
    hourly_summary = df.groupby("Hour")[market_cols].mean()
    print("\nhourly average summary")
    print(hourly_summary)

if "Date" in df.columns and len(market_cols) > 0:
    daily_summary = df.groupby("Date")[market_cols].mean()
    print("\ndaily average summary")
    print(daily_summary)
    
    

# winsorization for market columns

market_cols = [
    "Purchase Bid (MW)",
    "Sell Bid (MW)",
    "MCV (MW)",
    "Final Scheduled Volume (MW)",
    "MCP (Rs/MWh) *"
]

df_winsorized = df.copy()

for col in market_cols:
    if col in df_winsorized.columns:
        
        lower_limit = outlier_df.loc[outlier_df["column_name"] == col, "lower_limit"].values[0]
        upper_limit = outlier_df.loc[outlier_df["column_name"] == col, "upper_limit"].values[0]
        
        df_winsorized[col] = np.where(df_winsorized[col] < lower_limit, lower_limit, df_winsorized[col])
        df_winsorized[col] = np.where(df_winsorized[col] > upper_limit, upper_limit, df_winsorized[col])

print("\n Winsorization completed successfully")


# log transformation for market columns


for col in market_cols:
    if col in df_winsorized.columns:
        df_winsorized[col + "_log"] = np.log1p(df_winsorized[col])

print("\nLog transformation completed successfully")


# univarient graphs

print("\nunivariate graphs for market columns")
for col in market_cols:
    if col in df.columns:
        plt.figure(figsize=(8, 4))
        sns.boxplot(x=df[col], color="orange")
        plt.title(f"Boxplot of {col}")
        plt.xlabel(col)
        plt.show()

        plt.figure(figsize=(8, 5))
        sns.histplot(df[col], kde=True, bins=30, color="skyblue")
        plt.title(f"Histogram of {col}")
        plt.xlabel(col)
        plt.ylabel("Frequency")
        plt.show()
        
        
        
   #bivarient graphs

x_col = "Purchase Bid (MW)"
y_col = "MCP (Rs/MWh) *"

plt.figure(figsize=(8, 5))
sns.scatterplot(x=df[x_col], y=df[y_col], color="blue")
plt.title(f"{x_col} vs {y_col}")
plt.xlabel(x_col)
plt.ylabel(y_col)
plt.show()
  
x_col = "Mundra_temperature_2m (°C)"
y_col = "MCP (Rs/MWh) *"

plt.figure(figsize=(8, 5))
sns.scatterplot(x=df[x_col], y=df[y_col], color="green")
plt.title(f"{x_col} vs {y_col}")
plt.xlabel(x_col)
plt.ylabel(y_col)
plt.show()

        
# bivarient graphs


# 1. Temperature vs MCP



# 1. Mundra
plt.figure(figsize=(8, 5))
plt.scatter(df["Mundra_temperature_2m (°C)"], df["MCP (Rs/MWh) *"], alpha=0.5, color="skyblue")
plt.title("Mundra Temperature vs MCP")
plt.xlabel("Mundra_temperature_2m (°C)")
plt.ylabel("MCP (Rs/MWh) *")
plt.show()

# 2. Delhi
plt.figure(figsize=(8, 5))
plt.scatter(df["Delhi_temperature_2m (°C)"], df["MCP (Rs/MWh) *"], alpha=0.5, color="lightblue")
plt.title("Delhi Temperature vs MCP")
plt.xlabel("Delhi_temperature_2m (°C)")
plt.ylabel("MCP (Rs/MWh) *")
plt.show()

# 3. Mumbai
plt.figure(figsize=(8, 5))
plt.scatter(df["Mumbai_temperature_2m (°C)"], df["MCP (Rs/MWh) *"], alpha=0.5, color="lightgreen")
plt.title("Mumbai Temperature vs MCP")
plt.xlabel("Mumbai_temperature_2m (°C)")
plt.ylabel("MCP (Rs/MWh) *")
plt.show()







# 2. Humidity vs MCP


# 1. Mundra
plt.figure(figsize=(8, 5))
plt.scatter(df["Mundra_relative_humidity_2m (%)"], df["MCP (Rs/MWh) *"], alpha=0.5, color="skyblue")
plt.title("Mundra Relative Humidity vs MCP")
plt.xlabel("Mundra_relative_humidity_2m (%)")
plt.ylabel("MCP (Rs/MWh) *")
plt.show()

# 2. Delhi
plt.figure(figsize=(8, 5))
plt.scatter(df["Delhi_relative_humidity_2m (%)"], df["MCP (Rs/MWh) *"], alpha=0.5, color="lightblue")
plt.title("Delhi Relative Humidity vs MCP")
plt.xlabel("Delhi_relative_humidity_2m (%)")
plt.ylabel("MCP (Rs/MWh) *")
plt.show()

# 3. Mumbai
plt.figure(figsize=(8, 5))
plt.scatter(df["Mumbai_relative_humidity_2m (%)"], df["MCP (Rs/MWh) *"], alpha=0.5, color="lightgreen")
plt.title("Mumbai Relative Humidity vs MCP")
plt.xlabel("Mumbai_relative_humidity_2m (%)")
plt.ylabel("MCP (Rs/MWh) *")
plt.show()


# wind vs mcp

# 1. Mundra
plt.figure(figsize=(8, 5))
plt.scatter(df["Mundra_wind_speed_10m (km/h)"], df["MCP (Rs/MWh) *"], alpha=0.5, color="skyblue")
plt.title("Mundra Wind Speed vs MCP")
plt.xlabel("Mundra_wind_speed_10m (km/h)")
plt.ylabel("MCP (Rs/MWh) *")
plt.show()

# 2. Delhi
plt.figure(figsize=(8, 5))
plt.scatter(df["Delhi_wind_speed_10m (km/h)"], df["MCP (Rs/MWh) *"], alpha=0.5, color="lightblue")
plt.title("Delhi Wind Speed vs MCP")
plt.xlabel("Delhi_wind_speed_10m (km/h)")
plt.ylabel("MCP (Rs/MWh) *")
plt.show()

# 3. Mumbai
plt.figure(figsize=(8, 5))
plt.scatter(df["Mumbai_wind_speed_10m (km/h)"], df["MCP (Rs/MWh) *"], alpha=0.5, color="lightgreen")
plt.title("Mumbai Wind Speed vs MCP")
plt.xlabel("Mumbai_wind_speed_10m (km/h)")
plt.ylabel("MCP (Rs/MWh) *")
plt.show()




# multivarient graphs
#heatmap  for market columns

plt.figure(figsize=(10, 8))
sns.heatmap(df[market_cols].corr(), annot=True, cmap="coolwarm")
plt.title("Correlation Heatmap of Market Columns")
plt.show()

# 1. Purchase Bid vs MCP with Hour as color
plt.figure(figsize=(8, 5))
sns.scatterplot(
    data=df,
    x="Purchase Bid (MW)",
    y="MCP (Rs/MWh) *",
    hue="Hour",
    palette="tab20",
    alpha=0.6
)
plt.title("Purchase Bid vs MCP by Hour")
plt.xlabel("Purchase Bid (MW)")
plt.ylabel("MCP (Rs/MWh) *")
plt.legend(title="Hour", bbox_to_anchor=(1.05, 1), loc="upper left")
plt.show()


# 2. Sell Bid vs MCP with Hour as color
plt.figure(figsize=(8, 5))
sns.scatterplot(
    data=df,
    x="Sell Bid (MW)",
    y="MCP (Rs/MWh) *",
    hue="Hour",
    palette="tab20",
    alpha=0.6
)
plt.title("Sell Bid vs MCP by Hour")
plt.xlabel("Sell Bid (MW)")
plt.ylabel("MCP (Rs/MWh) *")
plt.legend(title="Hour", bbox_to_anchor=(1.05, 1), loc="upper left")
plt.show()

# MCV (MW) vs MCP (Rs/MWh) * with Hour as hue
plt.figure(figsize=(8, 5))
sns.scatterplot(
    data=df,
    x="MCV (MW)",
    y="MCP (Rs/MWh) *",
    hue="Hour",
    palette="tab20",
    alpha=0.6
)
plt.title("MCV vs MCP by Hour")
plt.xlabel("MCV (MW)")
plt.ylabel("MCP (Rs/MWh) *")
plt.legend(title="Hour", bbox_to_anchor=(1.05, 1), loc="upper left")
plt.show()



































































































































