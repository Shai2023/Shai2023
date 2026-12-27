# Taif Rainfall Prediction

**Individual research project** · Python · Machine Learning · Time Series

## Overview
Forecasts next-day precipitation near Taif using ERA5-Land reanalysis data from 2000–2025. The study aggregates hourly data into local daily observations and evaluates regression models using chronological training, validation, and independent test periods.

## Workflow
- Data preparation and feature engineering from lagged rainfall and meteorological variables.
- Chronological split: training (2000–2017), validation (2018–2021), and independent test (2022–2025).
- Compared Ridge Regression, Random Forest, Histogram Gradient Boosting, and Decision Tree against simple baselines.
- Tuned model hyperparameters using expanding-window cross-validation.

## Results
| Model | MAE (mm/day) | RMSE (mm/day) | R² |
|---|---:|---:|---:|
| Random Forest | 0.781 | **1.935** | 0.199 |
| Histogram Gradient Boosting | 0.784 | 1.943 | 0.192 |
| Decision Tree | 0.796 | 1.953 | 0.184 |
| Ridge | 0.786 | 1.959 | 0.179 |

Random Forest achieved the lowest RMSE on the independent 2022–2025 test set. The report also notes limited explained variability and underestimation of heavier rainfall.

## Tools
Python, Pandas, NumPy, Scikit-learn, ERA5-Land

## My contribution
Individual project: data preparation, exploratory analysis, feature engineering, model development, optimization, evaluation, and reporting.

## Research note
The target is gridded ERA5-Land precipitation near Taif, not gauge-validated local rainfall. Ground-station validation and further extreme-rainfall analysis are identified as future work.

## Files
Source notebook, processed data, and reproducibility files will be added here.
