# Banking Loan Risk & Repayment Difficulty Analysis

## 1. Project Overview

An end-to-end banking analytics project focused on identifying repayment difficulty patterns, analyzing customer segments, evaluating credit risk indicators, and developing a machine learning classification model.

The project integrates Python, SQL, Machine Learning, and Power BI to transform raw loan application data into actionable business insights.

## 2. Business Objectives

- Analyze loan portfolio composition and repayment difficulty patterns.
- Identify customer segments with higher observed repayment difficulty rates.
- Evaluate income, credit amount, education, age, and employment characteristics.
- Develop a machine learning model for repayment difficulty prediction.
- Analyze the trade-off between classification thresholds and review workload.
- Build interactive Power BI dashboards for business reporting.

## 3. Tools & Technologies

| Technology | Application |
|---|---|
| Python | Data analysis and preprocessing |
| Pandas | Data cleaning and transformation |
| NumPy | Numerical computations |
| Matplotlib & Seaborn | Data visualization |
| Scikit-learn | Machine learning and evaluation |
| SQL & SQLite | Data querying and business analysis |
| Power BI | Interactive dashboards |
| DAX | Business KPIs and calculated measures |
| Kaggle | Dataset and development environment |
| GitHub | Project documentation and version control |

## 4. Dataset Information

Source: [Home Credit Default Risk – Kaggle](https://www.kaggle.com/competitions/home-credit-default-risk/data)

| Attribute | Details |
|---|---|
| Dataset | application_train.csv |
| Total Applications | 307,511 |
| Original Features | 122 columns, including identifiers and target |
| Target Variable | TARGET |
| TARGET = 0 | No repayment difficulty recorded |
| TARGET = 1 | Repayment difficulty recorded |
| Difficulty Cases | 24,825 |
| Overall Difficulty Rate | 8.07% |

The dataset is not redistributed in this repository. Users should obtain it from the original source, subject to the applicable terms.

## 5. Project Workflow

```mermaid
flowchart TD
    A[Data Collection] --> B[Data Understanding]
    B --> C[Exploratory Data Analysis]
    C --> D[Missing Value Analysis]
    D --> E[Data Preprocessing]
    E --> F[Feature Engineering]
    F --> G[Machine Learning]
    G --> H[Model Evaluation]
    H --> I[Threshold Optimization]
    I --> J[SQL Business Analysis]
    J --> K[Power BI Dashboards]
    K --> L[Business Insights and Recommendations]
```

## 6. Data Cleaning & Feature Engineering

- Duplicate record and identifier validation
- Missing value analysis
- Data type validation
- Median imputation
- Conditional missing value treatment
- Missing value indicators
- Categorical encoding
- Numerical feature scaling
- Stratified train-test splitting
- Training-only preprocessing in the revised model pipeline

Engineered features include:

- AGE_YEARS
- AGE_GROUP
- INCOME_GROUP
- CREDIT_GROUP
- ANNUITY_INCOME_RATIO
- ANNUITY_GROUP
- EMPLOYMENT_STATUS

## 7. Key Portfolio Statistics

| Business KPI | Value |
|---|---:|
| Total Applications | 307,511 |
| Repayment Difficulty Cases | 24,825 |
| No Difficulty Cases | 282,686 |
| Repayment Difficulty Rate | 8.07% |
| Total Credit Amount | 184.21 Billion |
| Average Credit Amount | 599,026 |
| Average Income | 168,797.92 |
| Average Annuity | 27,108.57 |
| Average Customer Age | 43.94 years |
| Average Annuity-to-Income Ratio | 18.09% |
| Difficulty Associated Credit | 13.85 Billion |
| Difficulty Associated Credit Share | 7.52% |

Monetary values are reported in the original dataset units.

## 8. Machine Learning

Models explored:

- Logistic Regression
- Decision Tree Classifier
- Class-weighted Logistic Regression

Evaluation techniques:

- Accuracy
- Precision
- Recall
- F1 Score
- ROC-AUC
- Precision-Recall Analysis
- Confusion Matrix
- Validation-based threshold selection

### Final Logistic Regression Model

| Evaluation Metric | Approximate Test Result |
|---|---:|
| ROC-AUC | 0.751 |
| Accuracy | 85.36% |
| Precision | 24.29% |
| Recall | 38.43% |
| F1 Score | 0.298 |
| Selected Threshold | 0.68 |

### Confusion Matrix

Test dataset: 61,503 applications.

| Actual / Predicted | No Difficulty | Difficulty |
|---|---:|---:|
| No Difficulty | 50,592 | 5,946 |
| Difficulty | 3,057 | 1,908 |

### Classification Threshold Comparison

| Business Metric | Threshold 0.50 | Threshold 0.68 |
|---|---:|---:|
| Flagged Applications | 21,048 | 7,854 |
| False Positives | 17,641 | 5,946 |
| False Negatives | 1,558 | 3,057 |
| True Positives | 3,407 | 1,908 |

Increasing the classification threshold resulted in:

- 13,194 fewer flagged applications.
- 62.69% reduction in flagged application volume.
- 11,695 fewer false positives.
- 1,499 additional missed repayment difficulty cases.

This demonstrates the trade-off between potential operational review workload and identifying repayment difficulty cases.

## 9. SQL Analysis

The project uses SQLite to perform structured business analysis.

SQL concepts implemented:

- SELECT, WHERE and CASE WHEN
- GROUP BY and HAVING
- Aggregate functions
- JOIN operations
- Common Table Expressions
- Window functions
- Segment ranking
- Database constraints
- Primary keys
- Index optimization
- SQL views
- Data quality validation

## 10. Power BI Dashboards

### Dashboard 1 – Portfolio Overview
![Portfolio Overview](./01_Portfolio_Overview.png)

- Portfolio KPI Cards
- Repayment Status Distribution
- Loan Type Distribution
- Difficulty Rate by Income Type
- Interactive Slicers

### Dashboard 2 – Customer & Risk Analysis

![Customer Risk Analysis](./02_Customer_Risk_Analysis.png)

- Age Group Analysis
- Education Analysis
- Credit Group Analysis
- Employment Status Analysis
- Annuity-to-Income Ratio
- Difficulty Associated Credit

### Dashboard 3 – ML Model Performance

![ML Model Performance](./03_ML_Model_Performance.png) 

- Machine Learning Evaluation KPIs
- Confusion Matrix
- Classification Threshold Comparison
- Flagged Application Volume
- Model Business Impact

Dashboard screenshots will be added to the repository.

## 11. Key Business Insights

- Cash loans account for approximately 90.48% of applications.
- Cash loans exhibit a higher observed difficulty rate than revolving loans.
- Among income categories with at least 1,000 applications, the Working category has the highest observed difficulty rate at 9.59%.
- The 250K–500K credit segment has a difficulty rate of approximately 9.30%.
- The 500K–1M credit segment contains the largest number of repayment difficulty cases among the analyzed credit groups.
- Classification threshold adjustments significantly influence the balance between flagged application volume and missed difficulty cases.

These findings describe historical associations and do not establish causation.

## 12. Business Recommendations

- Evaluate risk indicators alongside sufficient segment sample sizes.
- Monitor repayment difficulty trends across loan portfolio segments.
- Validate classification thresholds against operational costs and review capacity.
- Conduct further model calibration and independent validation.
- Use human oversight and fairness assessments before considering operational applications.

## 13. Model Limitations

- The dataset is imbalanced.
- Repayment difficulty is not equivalent to confirmed loan default.
- The model does not establish causal relationships.
- Class-weighted model scores are not necessarily calibrated probabilities.
- Increasing the classification threshold reduces recall.
- The test dataset was explored during earlier experimentation.
- Independent external validation is required.
- Flagged application reductions do not establish actual financial savings.
- The model is intended for educational and analytical purposes, not automated lending decisions.

## 14. Planned Repository Structure

```text
banking-loan-risk-analysis/
├── notebooks/
├── sql/
├── powerbi/
├── screenshots/
├── results/
├── requirements.txt
├── README.md
└── .gitignore
```

## 15. Skills Demonstrated

- Banking and Credit Risk Analytics
- Exploratory Data Analysis
- Data Cleaning
- Feature Engineering
- Statistical Analysis
- Python Programming
- SQL and Database Management
- Machine Learning
- Model Evaluation
- Power BI and DAX
- Business Intelligence
- Data Storytelling

## 16. Conclusion

This project demonstrates an end-to-end analytical workflow combining banking domain concepts, data analysis, machine learning, SQL, and business intelligence.

The findings illustrate how portfolio analytics and model evaluation can support informed business discussions while recognizing the limitations of predictive models.

---

**Project Type:** End-to-End Data Analytics Portfolio Project

**Domain:** Banking, Lending and Credit Risk Analytics

**Tools:** Python | SQL | Machine Learning | Power BI
