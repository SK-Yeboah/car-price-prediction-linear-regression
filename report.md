# Predicting Automobile Prices Using Multiple Linear Regression Analysis

**Student Name**  
ALY6020: Predictive Analytics  
Northeastern University  
Date: November 11, 2025

---

## Abstract

This study employed multiple linear regression to predict automobile prices using a dataset of 205 vehicles with 26 distinct features. The analysis identified engine size, curb weight, and car length as the three most significant predictors of vehicle pricing. The final model achieved strong predictive performance with an R² value of 0.9097 on the test set, explaining approximately 91% of the variance in car prices. Engine size demonstrated the strongest positive influence on pricing, with each standardized unit increase associated with a $3,873.92 increase in predicted price. The model's root mean squared error (RMSE) of $2,669.93 indicates reasonable prediction accuracy for practical applications in automotive pricing strategies.

**Keywords:** multiple linear regression, automobile pricing, predictive modeling, feature importance

---

## Introduction

The automotive industry relies heavily on accurate pricing models to remain competitive in a dynamic marketplace. Understanding which vehicle characteristics most significantly influence pricing enables manufacturers and dealers to make informed decisions about product development, marketing strategies, and inventory management. This study employs multiple linear regression analysis to identify key predictors of automobile prices and evaluate the model's predictive accuracy.

## Method

### Data Collection and Preparation

The dataset comprised 205 automobile records with 26 features, including both numerical variables (e.g., engine size, curb weight, horsepower) and categorical variables (e.g., fuel type, car body style, brand). The data exhibited no missing values or duplicate entries, indicating high data quality. Feature engineering involved extracting car brand names from the vehicle model names and correcting typographical inconsistencies (e.g., "maxda" to "mazda," "porcshce" to "porsche").

### Statistical Analysis

Categorical variables were transformed using one-hot encoding, expanding the feature set from 26 to over 80 variables. The data were partitioned into training (80%, n = 164) and testing (20%, n = 41) sets using random sampling with a fixed seed for reproducibility. Standardization was applied to all features using StandardScaler to ensure mean of zero and standard deviation of one, a critical preprocessing step for linear regression models.

Multiple linear regression was performed using ordinary least squares estimation. Model performance was evaluated using three metrics: coefficient of determination (R²), root mean squared error (RMSE), and mean absolute error (MAE). Feature importance was assessed through the absolute values of standardized regression coefficients.

## Results

### Question 1: What Were the Three Most Significant Variables?

Analysis of the standardized regression coefficients revealed three variables with the highest absolute coefficient values:

1. **Engine size** (coefficient = 3,873.92)
2. **Curb weight** (coefficient = 3,367.44)
3. **Car length** (coefficient = -1,915.07)

#### Table 1: Top Fifteen Features Ranked by Absolute Coefficient Value

| Rank | Feature | Coefficient | Absolute Value |
|------|---------|-------------|----------------|
| 1 | Engine size | 3,873.92 | 3,873.92 |
| 2 | Curb weight | 3,367.44 | 3,367.44 |
| 3 | Car length | -1,915.07 | 1,915.07 |
| 4 | Wheelbase | 1,481.70 | 1,481.70 |
| 5 | Engine location (rear) | 1,372.86 | 1,372.86 |
| 6 | Car brand (Toyota) | -1,319.24 | 1,319.24 |
| 7 | Car body (hatchback) | -1,262.48 | 1,262.48 |
| 8 | Cylinder number (six) | -1,257.29 | 1,257.29 |
| 9 | Car width | 1,204.43 | 1,204.43 |
| 10 | Fuel system (2bbl) | 1,191.01 | 1,191.01 |
| 11 | Car body (sedan) | -1,190.75 | 1,190.75 |
| 12 | Car brand (Mitsubishi) | -1,178.90 | 1,178.90 |
| 13 | Bore ratio | -1,118.00 | 1,118.00 |
| 14 | Car brand (Dodge) | -1,115.67 | 1,115.67 |
| 15 | Car brand (BMW) | 1,012.30 | 1,012.30 |

*Note: Coefficients represent the change in price (in dollars) for a one standard deviation change in the predictor variable, holding all other variables constant.*

### Question 2: Which Had the Greatest Positive Influence on Car Prices?

Among the three most significant variables, **engine size exhibited the greatest positive influence** on automobile prices. The positive coefficient of $3,873.92 indicates that for every one standard deviation increase in engine size (approximately 38 cubic inches in the raw data), the predicted car price increases by $3,873.92, controlling for all other variables.

This finding aligns with consumer preferences for higher-powered vehicles and the manufacturing costs associated with larger engines. Curb weight demonstrated the second-largest positive influence (coefficient = $3,367.44), reflecting the relationship between vehicle mass and production costs, as well as consumer perceptions of build quality and safety associated with heavier vehicles.

Conversely, car length showed a negative coefficient (-$1,915.07), suggesting that when controlling for other factors such as engine size and weight, longer vehicles may be less desirable or associated with lower-priced vehicle segments.

### Question 3: How Accurate Was the Model?

The multiple linear regression model demonstrated **strong predictive performance** across several metrics:

#### Table 2: Model Performance Metrics

| Metric | Training Set | Testing Set |
|--------|-------------|-------------|
| **R² Score** | 0.9747 | 0.9097 |
| **RMSE** | $1,228.25 | $2,669.93 |
| **MAE** | $910.13 | $1,763.57 |
| **Sample Size** | 164 | 41 |

*Note: RMSE = Root Mean Squared Error; MAE = Mean Absolute Error*

#### Interpretation of Model Accuracy:

1. **R² Score (0.9097)**: The model explains approximately **91% of the variance** in car prices on the test set, indicating excellent predictive validity.

2. **RMSE ($2,669.93)**: The average prediction error is approximately $2,670, representing the typical deviation between predicted and actual prices.

3. **MAE ($1,763.57)**: On average, predictions deviate from actual prices by approximately $1,764.

4. **Generalization**: The modest difference between training R² (0.9747) and testing R² (0.9097) of only 0.065 suggests minimal overfitting, indicating the model maintains its predictive capabilities when applied to new data.

Given that the dataset's car prices ranged from approximately $5,000 to $45,000, a prediction error of $2,670 represents acceptable accuracy for practical applications in automotive pricing strategies.

## Discussion

The findings reveal that physical characteristics of automobiles—particularly engine size and curb weight—serve as primary drivers of vehicle pricing. This relationship likely reflects both manufacturing economics and consumer preferences for performance and perceived quality. The strong positive coefficient for engine size underscores the premium consumers place on engine displacement, which correlates with horsepower and acceleration capabilities.

The model's high R² value (0.9097) indicates excellent predictive validity, suggesting that the selected features capture the essential determinants of automobile pricing. However, several limitations warrant consideration:

1. The relatively small sample size (n = 205) may limit generalizability to the broader automotive market
2. The presence of multicollinearity among predictors (e.g., engine size and curb weight showed correlation > 0.80) may inflate standard errors
3. The model assumes linear relationships, which may not capture all pricing dynamics

### Recommendations for Future Research

1. **Regularization techniques**: Employ Ridge or Lasso regression to address multicollinearity
2. **Non-linear relationships**: Explore polynomial features or interaction terms
3. **Cross-validation**: Implement k-fold cross-validation for more robust performance estimates
4. **Larger datasets**: Expand sample size to improve generalizability

## Conclusion

This analysis successfully identified engine size, curb weight, and car length as the most significant predictors of automobile prices, with engine size demonstrating the strongest positive influence ($3,873.92 per standard deviation increase). The multiple linear regression model achieved strong predictive accuracy (R² = 0.9097, RMSE = $2,669.93), explaining over 90% of the variance in car prices.

These findings provide valuable insights for automotive industry stakeholders in:
- Pricing strategy development
- Product positioning
- Feature prioritization decisions
- Market analysis

The model's robust performance suggests its potential utility as a practical tool for automobile price estimation and market analysis in the automotive industry.

## References

Hastie, T., Tibshirani, R., & Friedman, J. (2009). *The elements of statistical learning: Data mining, inference, and prediction* (2nd ed.). Springer.

James, G., Witten, D., Hastie, T., & Tibshirani, R. (2013). *An introduction to statistical learning with applications in R*. Springer.

Scikit-learn developers. (2023). *Scikit-learn: Machine learning in Python* (Version 1.3.0) [Computer software]. https://scikit-learn.org/

---

## Appendix: Summary of Key Findings

### The Three Most Significant Variables:
1. **Engine size** (coefficient: $3,873.92)
2. **Curb weight** (coefficient: $3,367.44)  
3. **Car length** (coefficient: -$1,915.07)

### Greatest Positive Influence:
**Engine size** with a coefficient of $3,873.92

### Model Accuracy:
- **Testing R²**: 0.9097 (explains 91% of variance)
- **Testing RMSE**: $2,669.93
- **Testing MAE**: $1,763.57
- **Conclusion**: Highly accurate model with strong generalization capability

