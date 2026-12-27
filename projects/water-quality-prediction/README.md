# Water Quality Prediction

**Collaborative research project** · Machine Learning · Binary Classification

## Overview
This university research project investigates whether water-quality measurements can be used to classify water as potable or non-potable. The original notebook uses the Kaggle Water Potability dataset and compares a feed-forward neural network with a Support Vector Machine (SVM).

## Dataset
The notebook downloads the public `adityakadiwal/water-potability` Kaggle dataset. The CSV was not found among the recovered local files, so it is not included in this repository. The original workflow removes rows with missing values before training.

## Methods
- Exploratory data analysis and feature-distribution plots.
- 80/20 train-test split with a fixed random seed.
- Standard scaling.
- Feed-forward neural network with ReLU hidden layers and sigmoid output.
- Support Vector Classifier (SVC).
- Classification report and confusion matrix.

## Important reproducibility and evaluation notes
The recovered notebook contains a preprocessing issue: it calls `fit_transform` separately on the test set. The correct practice is to fit the scaler on training data and call `transform` on test data. This repository preserves the recovered source script; correct the scaler step before relying on test metrics.

The accompanying research paper reports a 96% result, while the recovered notebook's previous test results were around 66–67%. These figures come from different project artifacts and should not be presented as directly comparable or as independently verified results. Re-run the corrected pipeline and document the split, preprocessing, class balance, and metrics before making performance claims.

## Files
- `water_quality_prediction.py` — code extracted from the recovered notebook HTML export.
- `Water_Quality_Prediction.ipynb` — original notebook will be added as a separate artifact when committed.
- `Machine_learning_&_Neural_Network_methods_for_water_quality_predication.pdf` — project research paper (not yet committed).

## Team
Collaborative university research project. The recovered paper lists Shaimaa Sraj Al Zahrani among the authors and identifies the project as a team study.

## Tools
Python, Pandas, NumPy, Matplotlib, Seaborn, TensorFlow/Keras, Scikit-learn
