# Advertising Budget and Sales Analysis Using SAS

## Project Overview
This project examines the relationship between advertising expenditure and sales performance across three marketing channels: television, radio, and newspaper. Statistical analysis is used to identify key sales predictors and support data-driven marketing decisions.

## Business Objectives
- Identify which advertising channel has the strongest relationship with sales.
- Evaluate the statistical significance of advertising expenditure.
- Develop a simple linear regression model to predict sales.
- Provide business recommendations based on statistical findings.

## Tools and Techniques
- SAS Studio
- Data cleaning and validation
- Descriptive statistics
- Pearson correlation analysis
- Scatter plots
- Simple linear regression
- Residual analysis
- Sales prediction

## Dataset
The dataset contains 200 observations and four analytical variables:

- TV advertising budget
- Radio advertising budget
- Newspaper advertising budget
- Sales

All four variables were numeric, with no missing values.

### Data Source

The Advertising dataset is sourced from
An Introduction to Statistical Learning
by James, Witten, Hastie, and Tibshirani (2013).

[Download the original dataset](https://www.statlearning.com/s/Advertising.csv)

The dataset is publicly available through the
official textbook website and is not redistributed
in this repository.

## Key Findings

| Advertising Channel | Correlation with Sales | Relationship |
|---|---:|---|
| Television | 0.7822 | Strong positive |
| Radio | 0.5762 | Moderate positive |
| Newspaper | 0.2283 | Weak positive |

## Regression Analysis

Television advertising was selected for simple linear regression because it had the strongest correlation with sales.

- R-squared: 61.19%
- Adjusted R-squared: 60.99%
- P-value: less than 0.0001

**Regression Equation:**

Predicted Sales = 7.03259 + 0.04754 × TV Budget

Advertising budgets and sales are measured in thousands of dollars and thousands of units, respectively.

A television advertising budget of $150,000 produces an estimated sales prediction of approximately **14,164 units**.

## Business Recommendations
- Prioritize television advertising for further marketing investment evaluation.
- Consider radio advertising as a complementary marketing channel.
- Reassess newspaper advertising effectiveness before increasing expenditure.
- Use regression analysis to support sales forecasting and budget planning.

## Limitations
- The regression model considers television advertising only.
- Residual variability increases at higher advertising budgets, suggesting nonconstant variance.
- Correlation does not establish causation.
- Additional variables and multiple linear regression could improve predictive performance.

## Project Files

- [Advertising_Sales_Analysis.sas](Advertising_Sales_Analysis.sas) — SAS analysis code
- [Advertising_Sales_Analysis_Results.pdf](Advertising_Sales_Analysis_Results.pdf) — Statistical results and visualizations

The source dataset can be downloaded using the link in the Data Source section.

## Author
**Harleen Padda**

Data Analytics | Statistical Analysis | SAS
