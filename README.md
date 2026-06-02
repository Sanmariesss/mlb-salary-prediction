# MLB Player Salary Prediction — Hitters Dataset

**Course:** Data Analysis for Business — Luiss Guido Carli (2024/25)
**Team:** Sabina Nurseitova, Ceyla Kaya, Assima Amangeldina, Ziyi Dong
**Type:** Classification | Multinomial Logistic Regression | Team Project

---

# Introduction

This project applies multinomial logistic regression to predict the salary level of Major League Baseball (MLB) players based on their performance statistics from the 1986 and 1987 seasons. Salary is converted from a continuous variable into three categories — Low, Medium, and High — using tertile splits. The goal is to identify which performance metrics best predict a player's salary bracket and evaluate the model using cross-validation.

---

# Dataset

- **Source:** Hitters dataset (provided as part of the Data Analysis for Business course)
- **File:** `Hitters.csv`
- **Size:** 322 players × 20 variables
- **Target variable:** `SalaryLevel` — derived from `Salary` using tertile cutoffs (LowSalary / MediumSalary / HighSalary)
- **Key features:** `AtBat`, `Hits`, `HmRun`, `Runs`, `RBI`, `Walks`, `Years`, `CAtBat`, `CHits`, `CHmRun`, `CRuns`, `CRBI`, `CWalks`, `League`, `Division`, `PutOuts`, `Assists`, `Errors`, `NewLeague`

---

# Methods

## Tools and Environment
- **Language:** R
- **Libraries:** `ggplot2`, `corrplot`, `nnet`, `caret`
- **Environment:** RStudio / R Markdown
- **To install dependencies:**
```r
install.packages(c("ggplot2", "corrplot", "nnet", "caret"))
```

## Data Preprocessing

- Missing values in `Salary` imputed using median imputation
- Categorical variables (`League`, `Division`, `NewLeague`) converted to factors
- Outliers removed using IQR method (lower bound: Q1 − 1.5×IQR, upper bound: Q3 + 1.5×IQR)
- Salary categories created using tertile splits:
```r
Hitters$SalaryLevel = cut(Hitters$Salary,
  breaks = quantile(Hitters$Salary, probs = c(0, 1/3, 2/3, 1), na.rm = TRUE),
  labels = c("LowSalary", "MediumSalary", "HighSalary"),
  include.lowest = TRUE)
```

## Exploratory Data Analysis (EDA)

- Salary distribution histogram with density curve
- Q-Q plot and Shapiro-Wilk normality test
- Boxplot of salary by league and division
- Scatter plots of key performance metrics vs salary
- Correlation heatmap of all numerical features using `corrplot`

## Model

Multinomial logistic regression with `SalaryLevel` as the response variable and the full set of 19 performance predictors. Implemented using the `multinom` function from the `nnet` package.

## Model Evaluation

- **Error measure:** Classification error rate (misclassification rate)
- **Cross-validation method:** K-fold CV with K=5, selected based on the assignment seed derived from the closest team member's birthday to August 21

---

# Results

- Players with more career hits, career runs, and years of experience were more likely to fall in the HighSalary category
- The full multinomial model achieved a reasonable classification accuracy on the test folds
- K-fold cross-validation (K=5) was used to estimate prediction error beyond the training set
- A reduced model was explored to identify the most predictive subset of features

---

# How to Run

1. Clone the repository
2. Open `eda.Rmd` in RStudio
3. Place `Hitters.csv` and `Hitters_cleaned.csv` in the same folder
4. Click **Knit** to generate the full HTML report with all code and output

Alternatively, run `dataanalysis_eda__to_be_updated_.R` directly in RStudio for the EDA script.

---

## Repository Structure

```
├── eda.Rmd                              # Full R Markdown report (EDA + model + evaluation)
├── dataanalysis_eda__to_be_updated_.R   # EDA R script
├── Hitters.csv                          # Original dataset
├── Hitters_cleaned.csv                  # Preprocessed dataset
└── README.md
```
