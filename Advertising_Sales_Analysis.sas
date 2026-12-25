/*************************************************
Project: Advertising Budget and Sales Analysis
Author: Harleen Padda
Tool: SAS Studio
 *************************************************/

 /* 1. Data Import */
/* Update the file path to your dataset location */
proc import
    datafile="/your-folder/Advertising.csv"
    out=advertising dbms=csv replace;
    getnames=yes;
run;

/* Preview the first 10 observations */
proc print data=advertising(obs=10);
run;

/* 2. Data Exploration and Quality Assessment */
/* Remove unnecessary index column */
data advertising_clean;
	set advertising;
	drop VAR1;
run;

/* Examine dataset structure */
proc contents data=advertising_clean short;
run;

/* Check missing values */
proc means data=advertising_clean n nmiss;
	var TV radio newspaper sales;
run;

/* Data Quality Findings:
The cleaned dataset contains 200 observations
and four numeric variables. No missing values
were identified. The unnecessary index column
was removed while retaining all observations.
*/
/* 3. Descriptive Statistical Analysis */
title "Descriptive Statistics of Advertising and Sales";

proc means data=advertising_clean n mean median std min max maxdec=2;
	var TV radio newspaper sales;
run;

title;

/* Descriptive Statistics Findings:

Television has the highest average advertising
expenditure of $147,040, followed by newspaper
($30,550) and radio ($23,260).

Average product sales are approximately 14,020
units, ranging from 1,600 to 27,000 units.

No negative expenditure or sales values were
identified.

Further correlation and regression analysis
is required to evaluate the relationship
between advertising expenditure and sales.

/* 4. Pearson Correlation Analysis */
title "Correlation Between Advertising and Sales";

proc corr data=advertising_clean pearson;
	var TV radio newspaper;
	with sales;
run;

title;

/* Correlation Analysis Findings:

Television advertising has a strong positive
correlation with sales (r = 0.78222).

Radio advertising has a moderate positive
correlation (r = 0.57622), while newspaper
advertising has a weak positive correlation
(r = 0.22830).

All three relationships are statistically
significant at the 5% significance level.

Television is selected as the predictor
for the simple linear regression model
because it has the strongest correlation
with sales.

Correlation does not establish causation.
*/
/* 5. Data Visualization */
/* Television Advertising vs Sales */
title "Television Advertising vs Sales";

proc sgplot data=advertising_clean;
	scatter x=TV y=sales;
	xaxis label="TV Advertising Budget ($ Thousands)";
	yaxis label="Sales (Thousands of Units)";
run;

/* Radio Advertising vs Sales */
title "Radio Advertising vs Sales";

proc sgplot data=advertising_clean;
	scatter x=radio y=sales;
	xaxis label="Radio Advertising Budget ($ Thousands)";
	yaxis label="Sales (Thousands of Units)";
run;

/* Newspaper Advertising vs Sales */
title "Newspaper Advertising vs Sales";

proc sgplot data=advertising_clean;
	scatter x=newspaper y=sales;
	xaxis label="Newspaper Advertising Budget ($ Thousands)";
	yaxis label="Sales (Thousands of Units)";
run;

title;

/* Data Visualization Findings:

The television scatter plot shows a clear
positive relationship between advertising
expenditure and sales.

Radio advertising shows a moderate positive
trend with greater dispersion.

Newspaper advertising shows a weak positive
relationship with widely scattered observations.

These visual findings support the Pearson
correlation results and the selection of
television for simple linear regression.
*/
/* 6. Simple Linear Regression */
title "Simple Linear Regression: TV Advertising and Sales";
ods graphics on;

proc reg data=advertising_clean;
	model sales=TV;
	run;
quit;

ods graphics off;
title;

/* Simple Linear Regression Findings:

   Regression Equation:
   Predicted Sales = 7.03259 + 0.04754 * TV

   The model explains 61.19% of the variation
   in product sales (R-Square = 0.6119).

   Every additional $1,000 spent on television
   advertising is associated with approximately
   48 additional units of predicted sales.

   The overall regression model is statistically
   significant (F = 312.14, p < 0.0001).

   Therefore, the null hypothesis is rejected
   at the 5% significance level
    
   Television advertising is a significant
   predictor of sales, but other factors may
   also influence sales performance.*/
   
   
   
   /* 7. Residual Analysis */

proc reg data=advertising_clean noprint;
    model sales = TV;
    output out=regression_results
        p=predicted_sales
        r=residual;
run;
quit;

title "Residual Plot for TV Advertising Model";

proc sgplot data=regression_results;
    scatter x=predicted_sales y=residual;
    refline 0 / axis=y;
    xaxis label="Predicted Sales (Thousands of Units)";
    yaxis label="Residuals";
run;

title;

/* Residual Analysis Findings:

   The Q-Q plot indicates that the residuals
   are approximately normally distributed.

   However, the residual plot shows increasing
   variability as predicted sales increase,
   suggesting nonconstant error variance.

   Independence cannot be confirmed from
   the diagnostic plots alone.

   Although the model provides useful insights,
   predictions should be interpreted with
   caution, particularly at higher advertising
   expenditure levels.
*/

/* 8. Sales Prediction */

data sales_prediction;
    TV = 150;
    predicted_sales = 7.03259 + 0.04754 * TV;
    predicted_units = predicted_sales * 1000;
run;

title "Sales Prediction for $150,000 TV Budget";

proc print data=sales_prediction noobs;
    format predicted_sales 8.2 predicted_units 10.0;
run;

title;
/* Sales Prediction Findings:

   Based on the regression model, a television
   advertising budget of $150,000 is associated
   with predicted sales of approximately
   14,164 units.

   This estimate can support business planning
   and advertising budget decisions. However,
   actual sales may vary due to other factors
   not included in the model.
*/

/* 9. Business Recommendations

   1. Consider television advertising as a key
      channel for further marketing investment
      evaluation due to its strong relationship
      with sales.

   2. Evaluate radio advertising as a
      complementary marketing channel.

   3. Review newspaper advertising performance
      before allocating additional resources.

   4. Use the regression model to support
      sales forecasting and budget planning.

   5. Monitor actual sales against predicted
      sales to evaluate model performance.

   6. Consider additional business factors
      and advertising channels to improve
      future sales predictions.
*/

/* Sales Prediction Findings:

   Based on the regression model, a television
   advertising budget of $150,000 is associated
   with predicted sales of approximately
   14,164 units.

   This estimate can support business planning
   and advertising budget decisions. However,
   actual sales may vary due to other factors
   not included in the model.
*/

/* Sales Prediction Findings:

   Based on the regression model, a television
   advertising budget of $150,000 is associated
   with predicted sales of approximately
   14,164 units.

   This estimate can support business planning
   and advertising budget decisions. However,
   actual sales may vary due to other factors
   not included in the model.
*/

