# Data Mining Practice with KNIME

This repository contains KNIME workflows created for practicing basic data mining and data analysis concepts.

The project focuses on data exploration, visualization, missing value analysis, feature engineering, and distance measurement methods using KNIME Analytics Platform.

## Project Overview

This project includes two KNIME workflow files. The workflows were created as practice exercises for understanding common data mining tasks and preprocessing techniques.

The exercises cover both theoretical and practical data mining concepts, including:

* Data types and feature measurement scales
* Statistical analysis
* Data visualization
* Outlier detection
* Correlation analysis
* Missing value analysis
* Feature engineering
* Distance measurement methods

## Tools Used

* KNIME Analytics Platform
* Data Mining Nodes
* Visualization Nodes
* Statistical Analysis Nodes

## Files

| File      | Description                                                    |
| --------- | -------------------------------------------------------------- |
| `Q1.knwf` | KNIME workflow for the first part of the data mining practice  |
| `Q2.knwf` | KNIME workflow for the second part of the data mining practice |

## Main Topics

### Data Exploration

The workflows include basic data exploration using KNIME nodes such as CSV Reader and Statistics nodes. These steps are used to inspect numerical and nominal columns, view summary statistics, and understand the structure of the dataset.

### Statistical Analysis

The project includes statistical analysis concepts such as:

* Mean
* Median
* Variance
* Minimum and maximum values
* Numeric and nominal statistics

These statistics help summarize the dataset and identify important patterns.

### Outlier Detection

Box Plot visualization is used to detect potential outliers in numerical columns. The analysis is based on quartiles and the interquartile range.

The common outlier boundaries are calculated using:

* Lower bound: `Q1 - 1.5 * IQR`
* Upper bound: `Q3 + 1.5 * IQR`

Values outside this range can be considered potential outliers.

### Correlation Analysis

Linear Correlation is used to calculate the relationship between numerical features. A Heatmap visualization is used to display the correlation matrix and make relationships between variables easier to understand.

### Missing Value Analysis

The workflows include analysis of missing values in different columns. KNIME nodes such as Statistics View, Rule Engine, and Heatmap are used to identify and visualize missing data.

The missing value analysis helps show which columns have the highest number of missing records.

### Feature Engineering

A new feature is created using the Rule Engine node. For example, a passenger can be classified as alone based on family-related columns.

If both related family columns are equal to zero, the passenger is marked as alone. Otherwise, the passenger is marked as not alone.

### Missing Value Handling

The project also discusses different approaches for handling missing values, such as:

* Replacing missing values with mode
* Using default values
* Removing records
* Predicting missing values using other features
* Using machine learning models for imputation

The best method depends on the type of feature and the amount of missing data.

### Distance Measurements

The project includes practice with different distance measurement methods, including:

* Euclidean Distance
* Minkowski Distance
* Mahalanobis Distance

These methods are used to compare data points and understand how distance metrics behave under different data conditions.

## How to Use

1. Download or clone this repository.
2. Open KNIME Analytics Platform.
3. Import the `.knwf` workflow files.
4. Open each workflow.
5. Configure file paths if required.
6. Execute the workflow nodes.
7. Review the generated statistics, plots, heatmaps, and distance matrices.

## Notes

This project was created for practice and learning purposes.

Personal documents, answer files, student information, and original assignment files are not included in this repository.
