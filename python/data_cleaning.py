import pandas as pd

# Load Dataset
df = pd.read_csv(r"C:\Users\anush\Desktop\HR_Analytics_Project\Dataset\WA_Fn-UseC_-HR-Employee-Attrition.csv")
# Basic Information
print(df.head())
print(df.info())
print(df.shape)
print(df.describe())

# Missing Values
print(df.isnull().sum())

print("\nColumns:")
print(df.columns)

print("\nData Types:")
print(df.dtypes)

print("\nMissing Values:")
print(df.isnull().sum())

print("\nDuplicate Rows:", df.duplicated().sum())

# Employee Attrition Count
print("\nAttrition Count:")
print(df["Attrition"].value_counts())

# Gender Count
print("\nGender Count:")
print(df["Gender"].value_counts())

# Department Count
print("\nDepartment Count:")
print(df["Department"].value_counts())


