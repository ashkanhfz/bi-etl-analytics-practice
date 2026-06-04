# Flight Delay and Cancellation Prediction

This project is a data mining project focused on predicting flight delays and cancellations using historical flight data.

The goal of this project is to build machine learning models that can predict whether a flight will be delayed by more than 15 minutes or cancelled. The project includes data analysis, feature engineering, model training, model evaluation, and KNIME workflow implementation.

## Project Overview

Flight delays and cancellations are common problems in the aviation industry. They can cause financial losses, passenger dissatisfaction, airport congestion, and operational inefficiency.

This project uses flight data from 2015 to analyze delay patterns and build predictive models. A binary target variable is created to classify flights as delayed/cancelled or normal.

The target variable is defined as:

* `0`: The flight is not cancelled and has no significant delay
* `1`: The flight is cancelled or has a departure delay greater than 15 minutes

## Tools Used

* Python
* Jupyter Notebook
* Pandas
* Matplotlib
* Scikit-learn
* KNIME Analytics Platform
* PowerPoint

## Project Structure

| File / Folder                        | Description                                                                     |
| ------------------------------------ | ------------------------------------------------------------------------------- |
| `notebooks/DM-Project.ipynb`         | Main Python notebook for data analysis, feature engineering, and model training |
| `notebooks/backup-code.ipynb`        | Backup version of the project notebook                                          |
| `knime/DM-KNIME-Project.knwf`        | KNIME workflow version of the data mining project                               |
| `presentation/DM-Final-Project.pptx` | Final project presentation                                                      |
| `datasets/`                          | Folder for the required dataset                                                 |

## Required Dataset

The main dataset file is not included in this repository.

Required file:

| Dataset       | Description                                                       |
| ------------- | ----------------------------------------------------------------- |
| `flights.csv` | Flight records dataset used for delay and cancellation prediction |

The dataset should include flight-related features such as:

* Airline
* Origin airport
* Destination airport
* Scheduled departure time
* Scheduled arrival time
* Distance
* Departure delay
* Cancellation status
* Delay reasons

After downloading the dataset, place it inside the `datasets/` folder and update the file paths in the notebooks and KNIME workflow if required.

## Data Preprocessing

Several preprocessing steps are applied before training the models:

* Checking missing values
* Removing duplicate records
* Removing irrelevant columns
* Removing columns that cause data leakage
* Creating a binary target column
* Handling imbalanced data
* Detecting and removing outliers
* Preparing numerical and categorical features

## Data Leakage Prevention

Some columns are removed because they contain future information that would not be available before the flight departure. Using these columns would cause data leakage and make the model unrealistic.

Examples of removed future-related columns include:

* Actual departure time
* Actual arrival time
* Wheels off time
* Wheels on time
* Taxi out time
* Taxi in time
* Air time
* Arrival delay
* Delay reason columns
* Cancellation reason

## Feature Engineering

To improve model performance, several new features are created from historical flight information, such as:

* Average delay of recent flights
* Average delay of recent flights from the same airport
* Average delay of recent flights on the same route
* Average delay of recent flights for the same airline
* Average delay of recent flights for the same aircraft

These features help extract useful patterns from past flight behavior without using future information.

## Exploratory Data Analysis

The project analyzes the relationship between delay/cancellation and different flight features, including:

* Airline
* Origin airport
* Destination airport
* Flight distance
* Day of week
* Scheduled departure time
* Day of year
* Delay causes
* Cancellation patterns

The analysis helps identify which factors may have an effect on flight delay or cancellation.

## Machine Learning Models

Several machine learning models are tested and compared, including:

* Decision Tree
* Random Forest
* Multi-Layer Perceptron
* K-Nearest Neighbors
* Complement Naive Bayes
* Decision Tree Regression for soft classification

## Model Evaluation

Because the dataset is imbalanced, accuracy alone is not a reliable metric. The main evaluation metric used in this project is F1 Score.

Other evaluation metrics include:

* Precision
* Recall
* Accuracy
* Confusion Matrix

To avoid time-based data leakage, the dataset is sorted based on flight time and the last 20% of records are used as the test set.

## Results

The project shows that basic models perform poorly when only raw features are used. After applying preprocessing, outlier handling, oversampling, and feature engineering, the model performance improves significantly.

The best result is achieved using a Decision Tree model after feature engineering and outlier removal, reaching an F1 Score of about 51%.

This shows that careful feature engineering can improve prediction quality even when the original features are weak or the dataset is imbalanced.

## How to Use

1. Download or clone this repository.
2. Place `flights.csv` inside the `datasets/` folder.
3. Open the Jupyter notebook from the `notebooks/` folder.
4. Update the dataset path if needed.
5. Run the notebook cells in order.
6. To use the KNIME version, open KNIME Analytics Platform and import the `.knwf` file.
7. Update the CSV Reader path inside KNIME.
8. Execute the workflow nodes.

## Notes

This project was created for educational and data mining practice purposes.

The original dataset, personal documents, local file paths, temporary files, and private submission files are not included in this repository.
