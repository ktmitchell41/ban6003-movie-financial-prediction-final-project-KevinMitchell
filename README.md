### Movie Revenue and Profitability Prediction

## Project Overview

This project evaluates whether movie revenue and profitability can be predicted using information available before and after a movie's release. Movie metadata, cast and crew information, audience ratings, and descriptive keyword data were integrated into a single Analytical Base Table (ABT) and used to develop machine learning models for revenue and profitability forecasting.

The project compares historical post-release models with pre-production forecasting models to determine how accurately studio decision makers can predict financial outcomes before committing production resources.

## Business Problem

Movie studios invest significant resources in film development with limited certainty regarding financial outcomes. The objective of this project is to determine whether movie characteristics, production attributes, and audience-related information can be used to predict:

Whether a movie will generate above-median revenue
Whether a movie will be profitable

These predictions can support investment prioritization, risk assessment, and project evaluation.

## Data Sources

The project integrates the following datasets:

Dataset	Description:
movies_metadata.csv	Movie characteristics, financials, genres, and release information
credits_curated.csv	Director and cast information
keywords_curated.csv	Movie keyword metadata
ratings.csv	MovieLens audience ratings
links.csv	Mapping table for MovieLens, IMDb, and TMDB identifiers

The final analytical base table contains one row per movie.

## Repository Structure
.
├── data/
│ ├── credits_curated.csv
│ ├── keywords_curated.csv
│ ├── links.csv
│ ├── movies_metadata.csv
│ └── ratings.csv
│
├── notebooks/
│ └── movies_success_predictions.ipynb
│
├── outputs/
│ ├── abtFinal.csv
│ ├── abtPrelim.csv
│ ├── combined_model_comparison.csv
│ ├── data_dictionary.csv
│ └── profitability_model_comparison.csv
│ └── revenue_model_comparison.csv
│
├── sql/
│ └── sql_validation_queries.sql
│
├── reports/
│ └── movies_final_project.html
│
└── README.md

### Setup Instructions

## Prerequisites
The analysis was developed using:
Python 3.12.13
Jupyter Notebook
Pandas
NumPy
SQLite
Scikit-Learn

Install Required Packages: 
pip install -r requirements.txt

## GitHub Codespaces Setup

Clone or fork the repository
Open the repository in GitHub Codespaces
Allow the environment to finish installing dependencies
Open the notebook located in: notebooks/movie_success_prediction.ipynb
Select the project's Python kernel
Run all notebook cells from top to bottom

## Local Setup

Clone the repository:git clone <repository-url> cd <repository-name>
Create and activate a virtual environment: python -m venv .venv
Install dependencies: pip install -r requirements.txt
Launch Jupyter
Open: notebooks/movie_success_prediction.ipynb

## Running the Project
The notebook is designed to be executed sequentially from top to bottom.

Running the notebook performs the following tasks:
Loads and validates source datasets.
Profiles and assesses data quality.
Aggregates user-level ratings to the movie level.
Integrates source files into an Analytical Base Table (ABT).
Performs Python and SQL validation checks.
Creates derived variables and target outcomes.
Trains revenue prediction models.
Trains profitability prediction models.
Generates model comparison outputs.
Produces final project deliverables.

Successful execution creates files in: outputs/

Expected outputs include:
abtFinal.csv
abtPrelim.csv
combined_model_comparison.csv
data_dictionary.csv
profitability_model_comparison.csv
revenue_model_comparison.csv

Additional reports and exported notebook artifacts may be stored in: reports/




### Analytical Workflow
1. Validate source datasets
2. Profile and assess data quality
3. Aggregate rating-level data to the movie level
4. Integrate data sources into a single ABT
5. Validate ABT integrity using Python and SQL
6. Create derived features and target variables
7. Build and evaluate machine learning models
8. Interpret results and develop business recommendations

### Models Developed
## Revenue Models
Historical Revenue Model
Pre-Production Revenue Model

Target: high_revenue
Revenue greater than or equal to the dataset median.

## Profitability Models
Historical Profitability Model
Pre-Production Profitability Model

Target: profitability
Revenue minus budget greater than zero.

All models use Random Forest Classification.

### Key Findings
Historical revenue prediction achieved the strongest overall performance.
Revenue prediction was more accurate than profitability prediction.
Pre-production models demonstrated meaningful predictive power despite using only information available before release.
Historical audience engagement metrics substantially improved predictive performance.
Revenue and profitability represent different dimensions of movie success and should be evaluated separately.


### Outputs

The outputs directory contains:

Final Analytical Base Table (ABT)
Preliminary Analytical Base Table (ABT)
Combined Model Comparison Metrics
Data Dictionary
Revenue Model Comparison Metrics
Profitability Model Comparison Metrics


### Technologies Used
Python
Pandas
NumPy
SQLite
Scikit-Learn
Jupyter Notebook

### Author

## Kevin Mitchell

