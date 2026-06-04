# KNIME Classification and Data Mining Workflows

This repository contains KNIME workflows created for practicing classification, model evaluation, and data mining techniques.

The project includes workflows for working with credit card and heart disease datasets. The workflows were created using KNIME Analytics Platform and focus on building and evaluating machine learning models.

## Project Overview

This project includes several KNIME workflows for classification and evaluation tasks.

The main topics include

 Data preprocessing
 Decision Tree classification
 Cross-validation
 Model evaluation
 Confusion matrix analysis
 ROC curve analysis
 Gini index
 Gain ratio
 Handling imbalanced data
 Comparing classification results

## Tools Used

 KNIME Analytics Platform
 CSV Reader
 Decision Tree Learner
 Decision Tree Predictor
 Scorer
 ROC Curve
 X-Partitioner
 X-Aggregator
 Correlation Nodes

## Project Structure

 File  Folder             Description
 ------------------------  -----------------------------------------------
 `workflowsQ1_P1.knwf`    KNIME workflow for the first part of Question 1
 `workflowsQ1_P2_3.knwf`  KNIME workflow for parts 2 and 3 of Question 1  
 `workflowsQ2_P1_2.knwf`  KNIME workflow for parts 1 and 2 of Question 2  
 `workflowsQ2_P3.knwf`    KNIME workflow for part 3 of Question 2
 `workflowsQ2_P4.knwf`    KNIME workflow for part 4 of Question 2
 `workflowsQ2_P5.knwf`    KNIME workflow for part 5 of Question 2
 `datasets`               Folder for required datasets

## Required Datasets

The original datasets are not included in this repository.

To run the workflows, place the required datasets inside the `datasets` folder

 Dataset               Used For
 --------------------  --------------------
 `credit cards.csv`    Question 1 workflows
 `heart diagnose.csv`  Question 2 workflows

After adding the datasets, update the file paths in the CSV Reader nodes inside KNIME.

## Question 1 Credit Card Classification

The first set of workflows uses a credit card dataset for classification practice.

The workflow includes

 Reading the credit card dataset
 Filtering unnecessary columns
 Checking correlation between variables
 Training a Decision Tree model
 Evaluating the model using a confusion matrix
 Reviewing accuracy, precision, recall, and ROC results
 Testing model performance using cross-validation

## Question 2 Heart Disease Classification

The second set of workflows uses a heart disease diagnosis dataset.

The workflow includes

 Reading the heart disease dataset
 Preparing categorical and numerical columns
 Training classification models
 Evaluating model performance
 Comparing results across different workflow parts

## How to Use

1. Download or clone this repository.
2. Open KNIME Analytics Platform.
3. Import the `.knwf` workflow files from the `workflows` folder.
4. Place the required datasets inside the `datasets` folder.
5. Open each workflow.
6. Update the CSV Reader node paths to match your local dataset location.
7. Execute the workflow nodes.
8. Review the prediction results, confusion matrix, ROC curve, and evaluation metrics.

## Notes

This project was created for practice and learning purposes.

Original answer files, personal documents, student information, local file paths, and assignment PDFs are not included in this repository.
