# Diabetic Patient Readmission Risk — Healthcare Analytics Project

## Overview
A full-stack healthcare analytics pipeline built on the [Diabetes 130-US Hospitals dataset](https://www.kaggle.com/datasets/brandao/diabetes) from Kaggle. This project predicts 30-day hospital readmission risk for diabetic patients and surfaces findings through two audience-specific dashboards.

**The real-world problem:** Hospital readmission within 30 days is one of the most expensive and preventable challenges in the US healthcare system. CMS financially penalizes hospitals for excess readmissions. This project builds a risk triage tool that mirrors what actual health systems use to identify high-risk patients at discharge and target them for intervention.

---

## Goals
1. **Clinical** — Identify diabetic patients at high risk of 30-day readmission so care teams can intervene at discharge
2. **Portfolio** — Demonstrate a complete healthcare analytics pipeline from raw data to BI dashboards

---

## Tech Stack
| Layer | Tool |
|---|---|
| Data Storage | PostgreSQL |
| Data Processing | Python / pandas |
| Machine Learning | scikit-learn, XGBoost |
| Clinical Dashboard | Tableau Public |
| Operational Dashboard | Power BI Desktop |

---

## Project Structure
diabetes-readmission-analytics/
├── data/
│   └── diabetic_data.csv          # Raw Kaggle dataset
├── sql/
│   └── schema.sql                 # PostgreSQL schema
├── notebooks/
│   ├── 01_eda.ipynb               # Data cleaning & EDA
│   └── 02_model.ipynb             # ML modeling
├── exports/
│   ├── diabetes_cleaned.csv       # Cleaned dataset
│   └── predictions.csv            # Model predictions & risk scores
├── screenshots/
│   └── power_bi_dashboard.pdf     # Power BI operational dashboard
└── README.md

---

## Key Findings
- **Prior inpatient visits** is the strongest predictor of 30-day readmission — patients with 8+ prior visits face a ~44% readmission rate vs ~8% for first-time patients
- **Insulin dose changes** signal clinical instability — patients with downward adjustments have the highest readmission rates (13.9%)
- **Missing A1C tests** are themselves a risk signal — untested patients have higher readmission rates than those with abnormal results
- **Younger diabetic patients (20-30)** have disproportionately high readmission rates, suggesting more severe or poorly controlled disease

---

## Machine Learning Models
Three models were evaluated for binary classification (readmitted within 30 days vs. not):

| Model | ROC-AUC | Recall (class 1) |
|---|---|---|
| Logistic Regression | 0.6375 | 0.51 |
| Random Forest | 0.6362 | 0.01 |
| XGBoost | 0.6538 | 0.53 |

Random forest was dropped due to near-zero recall on the minority class. Both logistic regression and XGBoost are retained — logistic regression for interpretability, XGBoost for best predictive performance.

The 0.63-0.65 AUC range is consistent with published benchmarks on this dataset. Administrative data alone has inherent limitations for readmission prediction; real health systems augment with lab values and socioeconomic factors.

---

## Dashboards
- **Tableau Clinical Dashboard** (patient risk factors, readmission rates by age/insulin/diagnosis):
[View on Tableau Public](https://public.tableau.com/views/DiabeticPatientReadmissionRisk-ClinicalDashboard/ClinicalDashboard)

- **Power BI Operational Dashboard** (hospital efficiency, discharge patterns, patient volume):
See `screenshots/power_bi_dashboard.pdf`

---

## Dataset
- **Source:** [Diabetes 130-US Hospitals (1999-2008)](https://www.kaggle.com/datasets/brandao/diabetes)
- **Size:** 101,766 patient encounters, 50 features
- **Target:** 30-day readmission (binary: `<30` = 1, everything else = 0)
- **Class imbalance:** ~11% positive cases — handled via `class_weight='balanced'` and `scale_pos_weight`