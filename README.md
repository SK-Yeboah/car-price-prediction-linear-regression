# Car Price Prediction - Linear Regression Analysis

## Project Overview
This project performs a comprehensive linear regression analysis to predict car prices using a dataset of 205 cars with 26 features.

## Setup Instructions

### 1. Activate Virtual Environment
```bash
source venv/bin/activate
```

### 2. Verify Installation
The following packages have been installed:
- pandas >= 2.0.0
- numpy >= 1.24.0
- matplotlib >= 3.7.0
- seaborn >= 0.12.0
- scikit-learn >= 1.3.0
- scipy >= 1.10.0
- jupyter >= 1.0.0
- ipykernel >= 6.25.0

### 3. Run the Notebook
```bash
jupyter notebook midweek.ipynb
```

Or use Jupyter Lab:
```bash
jupyter lab midweek.ipynb
```

### 4. Deactivate Virtual Environment (when done)
```bash
deactivate
```

## Project Structure
```
MID_WEEK/
├── DATA/
│   ├── CarPrice_Assignment.csv       # Dataset
│   └── Data Dictionary - carprices.xlsx
├── midweek.ipynb                     # Main analysis notebook
├── requirements.txt                  # Python dependencies
├── venv/                             # Virtual environment
└── README.md                         # This file
```

## Analysis Steps in Notebook

1. **Data Loading & Exploration**
   - Load and inspect the dataset
   - Statistical summaries
   - Data type analysis

2. **Data Quality Check**
   - Missing value detection
   - Duplicate checking
   - Data validation

3. **Feature Engineering**
   - Extract car brands from car names
   - Clean brand naming inconsistencies
   - Drop unnecessary columns

4. **Exploratory Data Analysis**
   - Correlation analysis
   - Visualization of relationships
   - Categorical feature analysis

5. **Data Preparation**
   - One-hot encoding for categorical variables
   - Outlier detection
   - Multicollinearity check

6. **Model Building**
   - Train-test split (80/20)
   - Feature scaling (StandardScaler)
   - Linear regression model training

7. **Model Evaluation**
   - Performance metrics (R², RMSE, MAE)
   - Residual analysis
   - Feature importance
   - Diagnostic plots

## Key Findings

### Model Performance
- **Training R²**: High explanatory power
- **Testing R²**: Good generalization
- **RMSE**: Prediction error in dollars
- **MAE**: Average absolute error

### Top Price Drivers
1. Engine size
2. Curb weight
3. Horsepower
4. Car width
5. Car length

### Brand Impact
Luxury brands (Porsche, Jaguar, BMW) command significantly higher prices.

## Requirements
- Python 3.13.5 or compatible version
- See `requirements.txt` for complete package list

## License
Academic project for ALY6020 Predictive Analytics

## Author
Samuel - Northeastern University

