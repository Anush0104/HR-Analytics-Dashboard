from data_cleaning import df
import pandas as pd
import matplotlib.pyplot as plt

# ==========================
# Chart 1: Employee Attrition Count
# ==========================
df["Attrition"].value_counts().plot(kind="bar")

plt.title("Employee Attrition")
plt.xlabel("Attrition")
plt.ylabel("Employees")

plt.show()


# ==========================
# Chart 2: Employee Attrition Count (Matplotlib)
# ==========================
attrition = df["Attrition"].value_counts()

plt.figure(figsize=(6,4))
plt.bar(attrition.index, attrition.values)

plt.title("Employee Attrition")
plt.xlabel("Attrition")
plt.ylabel("Number of Employees")

plt.show()


# ==========================
# Chart 3: OverTime vs Attrition
# ==========================
overtime = pd.crosstab(df["OverTime"], df["Attrition"])

overtime.plot(kind="bar", figsize=(6,4))

plt.title("OverTime vs Attrition")
plt.xlabel("OverTime")
plt.ylabel("Number of Employees")

plt.show()


# ==========================
# Chart 4: Department-wise Attrition
# ==========================
department_attrition = pd.crosstab(df["Department"], df["Attrition"])

department_attrition.plot(kind="bar", figsize=(8,5))

plt.title("Department-wise Attrition")
plt.xlabel("Department")
plt.ylabel("Number of Employees")

plt.xticks(rotation=0)

plt.show()


# ==========================
# Chart 5: Age Distribution
# ==========================
plt.figure(figsize=(8,5))

plt.hist(df["Age"], bins=10)

plt.title("Age Distribution of Employees")
plt.xlabel("Age")
plt.ylabel("Number of Employees")

plt.show()


# ==========================
# Chart 6: Monthly Income Distribution
# ==========================
plt.figure(figsize=(8,5))

plt.hist(df["MonthlyIncome"], bins=15)

plt.title("Monthly Income Distribution")
plt.xlabel("Monthly Income")
plt.ylabel("Number of Employees")

plt.show()


# ==========================
# Chart 7: Job Role vs Attrition
# ==========================
job_role = pd.crosstab(df["JobRole"], df["Attrition"])

job_role.plot(kind="bar", figsize=(12,6))

plt.title("Job Role vs Attrition")
plt.xlabel("Job Role")
plt.ylabel("Employees")

plt.xticks(rotation=45)

plt.show()


# ==========================
# Chart 8: Work Life Balance vs Attrition
# ==========================
work_life = pd.crosstab(df["WorkLifeBalance"], df["Attrition"])

work_life.plot(kind="bar", figsize=(6,4))

plt.title("Work Life Balance vs Attrition")
plt.xlabel("Work Life Balance")
plt.ylabel("Employees")

plt.show()


# ==========================
# Chart 9: Job Satisfaction vs Attrition
# ==========================
job_satisfaction = pd.crosstab(df["JobSatisfaction"], df["Attrition"])

job_satisfaction.plot(kind="bar", figsize=(7,5))

plt.title("Job Satisfaction vs Attrition")
plt.xlabel("Job Satisfaction")
plt.ylabel("Number of Employees")

plt.show()