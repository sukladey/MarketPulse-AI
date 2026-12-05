# MarketPulse AI
### Marketing Campaign Analytics & Subscription Prediction

MarketPulse AI is an end-to-end data analytics and machine learning project that analyzes bank marketing campaign data to identify response patterns, evaluate campaign performance, and predict the likelihood of customer subscription.

## Project Objectives

- Analyze marketing campaign performance using SQL.
- Identify customer response patterns across demographic groups.
- Compare campaign channels and contact strategies.
- Build machine learning models to predict subscription outcomes.
- Present actionable analytical insights through Power BI dashboards.

## Technology Stack

- **Programming:** Python
- **Data Analysis:** Pandas, NumPy
- **Visualization:** Matplotlib, Seaborn, Plotly
- **Machine Learning:** Scikit-learn
- **Database:** MySQL
- **Business Intelligence:** Power BI
- **Development:** Jupyter Notebook, VS Code, Git, GitHub

## Dataset

Source: UCI Machine Learning Repository – Bank Marketing

https://archive.ics.uci.edu/dataset/222/bank+marketing

- 45,211 campaign-contact records
- 17 original attributes
- Target variable: `y` (subscription: yes/no)


## Project Workflow

1. **Data Collection:** Downloaded the Bank Marketing dataset from UCI.
2. **Data Cleaning:** Handled missing values, duplicates, data types, and prepared the analytical dataset.
3. **Exploratory Data Analysis:** Investigated subscription patterns across age groups, occupations, contact methods, and campaign attributes.
4. **Campaign Segmentation:** Analyzed response patterns across different campaign groups.
5. **Machine Learning:** Trained and compared Logistic Regression and Random Forest models.
6. **MySQL Analytics:** Stored campaign data and developed SQL views for business analysis.
7. **Power BI Dashboard:** Built interactive dashboards for executive reporting, campaign performance, customer insights, and predictive analytics.

## Dashboard Pages

- Executive Overview
- Campaign Performance
- Customer Insights
- Predictive Analytics

## Machine Learning

Models evaluated:
- Logistic Regression
- Random Forest

Model evaluation includes:
- Accuracy
- Precision
- Recall
- F1-score
- ROC-AUC
- Confusion Matrix
- Feature Importance

## Repository Structure

```text
MarketPulseAI/
├── data/
│   ├── raw/
│   └── processed/
├── notebooks/
├── src/
├── sql/
├── reports/
├── dashboard/
├── tests/
├── docs/
├── models/
├── requirements.txt
└── README.md
```

## Business Insights

This project helps explore:

- Which customer groups show higher subscription response rates.
- How subscription outcomes vary across contact channels.
- How previous campaign outcomes relate to current responses.
- Which customer and campaign attributes contribute to model predictions.
- How machine learning can support data-driven marketing decisions.

## Important Data Limitations

- Each dataset row represents a campaign contact record, not necessarily a unique customer.
- The dataset does not contain actual marketing expenditure, attributable revenue, or transaction data. Therefore, actual ROI, CAC, and profitability cannot be calculated.
- The `duration` feature is excluded from pre-call prediction because it is only known after a call.
- Model predictions are estimates, not confirmed future customer outcomes.
- The dataset's month field does not include a year, so it should not be interpreted as a complete calendar-year trend.

## Project Status

Completed: Data cleaning, exploratory analysis, campaign segmentation, machine learning, SQL analytics, and Power BI dashboard development.

## Author

**Sukla Dey**

- GitHub: https://github.com/sukladey
- LinkedIn: https://www.linkedin.com/in/sukla-dey-92315b293
