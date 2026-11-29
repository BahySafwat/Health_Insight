import pandas as pd
import matplotlib.pyplot as plt

# read the data
file = "Health-Care_Project_Additional.xlsx"
patients = pd.read_excel(file, sheet_name="Sheet1")
doctors = pd.read_excel(file, sheet_name="Doctors_Directory")
hospitals = pd.read_excel(file, sheet_name="Hospitals_Directory")

print(patients.shape)
print(patients.head())

# check for nulls and duplicates
print(patients.isnull().sum())
print(patients.duplicated().sum())

# fix names
patients["Patient Name"] = patients["Patient Name"].str.title()

# fix dates
patients["Date of Admission"] = pd.to_datetime(patients["Date of Admission"])
patients["Discharge Date"] = pd.to_datetime(patients["Discharge Date"])

# fix typo
patients["Category_Time_Spent"] = patients["Category_Time_Spent"].replace("Extermely long", "Extremely long")

# join doctors and hospitals
data = patients.merge(doctors, on="Doctor", how="left")
data = data.merge(hospitals, on="Hospital", how="left")
print(data.shape)


# patients per condition
conditions = data["Medical Condition"].value_counts()
print(conditions)

# avg bill per condition
bill_condition = data.groupby("Medical Condition")["Billing Amount"].mean()
print(bill_condition)

# avg days by admission type
days_type = data.groupby("Admission Type")["Days_Spent_In_Hospital"].mean()
print(days_type)

# total bill by insurance
insurance = data.groupby("Insurance Provider")["Billing Amount"].sum()
print(insurance)

# patients per city
cities = data["City"].value_counts()
print(cities)


# chart 1
conditions.plot(kind="bar")
plt.title("Patients by Condition")
plt.ylabel("Patients")
plt.tight_layout()
plt.savefig("chart1_conditions.png")
plt.show()

# chart 2
days_type.plot(kind="bar", color="orange")
plt.title("Avg Days by Admission Type")
plt.ylabel("Days")
plt.tight_layout()
plt.savefig("chart2_days.png")
plt.show()

# chart 3
insurance.plot(kind="bar", color="green")
plt.title("Total Bill by Insurance")
plt.ylabel("Bill")
plt.tight_layout()
plt.savefig("chart3_insurance.png")
plt.show()

# chart 4
cities.plot(kind="barh", color="purple")
plt.title("Patients by City")
plt.xlabel("Patients")
plt.tight_layout()
plt.savefig("chart4_cities.png")
plt.show()
