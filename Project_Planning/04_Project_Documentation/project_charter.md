# Project Charter

## 1. Project Information

| Parameter | Description |
|---|---|
| Project Title | Product Experimentation & Causal Impact Analytics |
| Project ID | EXP001 |
| Project Category | Product Analytics |
| Project Level | Advanced |
| Project Focus | User Activation, Engagement & Retention |
| Experiment Type | Randomized A/B Testing |

## 2. Business Problem

The SaaS product experiences challenges with user activation, feature adoption, and long-term retention. Many newly registered users fail to complete onboarding and engage with core product features.

The business needs to determine whether a redesigned onboarding experience can improve user activation and overall product engagement.

## 3. Project Objectives

- Measure user activation and onboarding performance.
- Analyze feature adoption and user engagement.
- Evaluate 7-day and 30-day retention.
- Measure the impact of redesigned onboarding through A/B testing.
- Estimate treatment effects using statistical and causal analysis.
- Develop data-driven product recommendations.

## 4. Proposed Solution

Conduct a randomized A/B experiment comparing two onboarding experiences:

- **Control Group (A):** Existing onboarding experience.
- **Treatment Group (B):** Redesigned onboarding with guided tutorials, feature introductions, and an interactive checklist.

Eligible users will be randomly assigned to each group using a 50/50 allocation.

## 5. Key Performance Indicators

| KPI Category | Metrics |
|---|---|
| Primary KPI | 7-Day Activation Rate |
| Secondary KPIs | Feature Adoption, Engagement, D7 Retention, D30 Retention |
| Guardrail KPIs | Onboarding Completion, Error Rate, Onboarding Time, Early Drop-off |

## 6. Analytical Methodology

- Data Cleaning and Validation
- Exploratory Data Analysis (EDA)
- Product Metrics Analysis
- A/B Testing
- Hypothesis Testing
- Statistical Significance Testing
- Confidence Interval Estimation
- Treatment Effect Measurement
- Causal Impact Analysis

## 7. Technology Stack

| Category | Tools |
|---|---|
| Data Preparation | Excel, Python |
| Database | SQL Server (SSMS) |
| Data Warehouse | Google BigQuery |
| Data Transformation | dbt |
| Statistical Analysis | Python, Pandas, SciPy, Statsmodels |
| Data Visualization | Tableau / Power BI |
| Version Control | Git, GitHub |

## 8. Project Deliverables

1. Prepared and validated datasets
2. SQL data cleaning and analysis scripts
3. BigQuery data warehouse
4. dbt transformation models
5. Product KPI analysis
6. A/B testing results
7. Causal impact analysis
8. Interactive analytics dashboard
9. Business insights and recommendations
10. GitHub project documentation

## 9. Success Criteria

The project will be considered successful when it:

- Establishes reliable and clearly defined product KPIs.
- Evaluates the experiment using appropriate statistical methods.
- Quantifies the impact of redesigned onboarding.
- Assesses potential negative effects through guardrail metrics.
- Translates analytical findings into actionable product recommendations.

## 10. Expected Business Outcome

Provide evidence-based recommendations on whether redesigned onboarding should be adopted to improve user activation, product engagement, and retention.

The final analysis will support informed product decisions and demonstrate the business value of product experimentation.