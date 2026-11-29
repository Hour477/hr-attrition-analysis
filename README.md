# HR Attrition Analysis: Who Is Leaving Early, and Why?

An end-to-end data analysis project that identifies which employees a company is losing, how early they leave, and which signals are linked to early attrition.

**Tools:** Python (pandas, matplotlib) · SQL Server · Power BI · Figma

![Dashboard - Who is Leaving](dashboard/page1_who_leaves.png)

---

## Business Problem

The company is losing employees, especially in their first two years. HR wants to know:

> **Which group is the company losing, and what signals warn us that an employee may leave early?**

**Decision-maker:** HR department (retention programs and workforce planning).

---

## Dataset

- **Source:** [IBM HR Analytics Employee Attrition & Performance](https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset) (Kaggle)
- **Size:** 1,470 employees, 35 columns
- **Note:** This is a fictional dataset created by IBM data scientists for learning purposes.

---

## Project Workflow

| Step | Tool | What I did |
|---|---|---|
| 1. Data understanding | Python | Checked size, data types, missing values and duplicates |
| 2. Data cleaning | Python | Dropped 6 constant/unreliable columns, encoded attrition as 1/0, created tenure groups, age groups and a new-employee flag |
| 3. Exploratory analysis | Python | Compared attrition rates across job role, age, overtime, tenure, travel and satisfaction |
| 4. Business questions | SQL Server | Answered 6 business questions and validated all Python results |
| 5. Dashboard design | Figma | Designed a consistent 3-page layout |
| 6. Dashboard | Power BI | Built an interactive dashboard with DAX measures, page filters and navigation |

---

## Key Findings

1. **Overall attrition rate is 16.1%** (237 of 1,470 employees).
2. **New employees leave at almost double the rate.** Employees with 2 years of service or less have a **29.8%** attrition rate.
3. **Overtime is the strongest early-warning signal.** Among new employees, those working overtime have a **51.0%** attrition rate vs **20.6%** for those who don't.
4. **A small group drives a large share of attrition.** New employees who work overtime and are aged 35 or younger: **56 employees (4% of the workforce), 67.9% attrition, 16% of all leavers.**
5. **Highest risk vs biggest loss are different.** Sales Representatives have the highest attrition rate (**39.8%**), but Laboratory Technicians, Sales Executives and Research Scientists together account for **70% of all leavers**.
6. **Low income and low job satisfaction are linked to higher attrition:** under 3K monthly income **28.6%** vs 10K+ **8.9%**; low satisfaction **22.8%** vs very high **11.3%**.
7. **No clear link between time since last promotion and attrition** was found in this data.

---

## Recommendations

| Finding | Recommendation | Decision-maker | Metric to track |
|---|---|---|---|
| New employees working overtime leave at 51% | Review overtime allocation for employees in their first 2 years | HR + department managers | Early attrition rate (≤ 2 years) |
| High-risk group: 4% of staff, 16% of leavers | Create a first-year retention program (onboarding, mentoring, regular check-ins) for this profile | HR | Attrition rate of the high-risk group |
| 3 roles = 70% of all leavers | Prioritize retention efforts in Lab Technician, Sales Executive and Research Scientist roles | HR + role managers | Number of leavers per role |
| Sales Representatives: 39.8% attrition | Investigate role-specific causes (workload, targets, pay) through exit interviews | Sales management | Sales Rep attrition rate |

---

## Limitations

- The dataset is **fictional** (created by IBM), so results show the analysis approach, not real company facts.
- The data is a **single snapshot**, with no time periods, so trends over time can't be measured.
- Findings are **associations, not proven causes**. For example, overtime is linked to higher attrition, but this analysis doesn't prove it causes it.
- Some groups are **small** (e.g. the high-risk group has 56 employees), so their rates should be read with caution.
- The high-risk group was defined **after exploring the data**, so it should be validated on new data.

---

## Repository Structure

```
hr-attrition-analysis/
├── data/
│   ├── WA_Fn-UseC_-HR-Employee-Attrition.csv
│   └── hr_attrition_clean.csv
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_cleaning.ipynb
│   └── 03_eda.ipynb
├── sql/
│   └── attrition_analysis.sql
├── dashboard/
│   ├── HR_Attrition.pbix
│   ├── page1_who_leaves.png
│   ├── page2_early_leavers.png
│   └── page3_signals.png
└── README.md
```

---

## Dashboard Pages

**1. Who is Leaving?** Overall attrition, attrition by job role and tenure, and each role's share of leavers.

![Dashboard - Who Leaving](dashboard/page2_Who_Leaving.png)

**2. Who is Leaving Early?** Employees with 2 years of service or less, by overtime, age group and business travel.

![Dashboard - Early Leavers](dashboard/page2_early_leavers.png)

**3. What Signals Early Attrition?** The high-risk group, and attrition by job satisfaction, monthly income and time since last promotion.

![Dashboard - Signals](dashboard/page3_signals.png)


