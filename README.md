# Student Performance Data Analysis Using R

## Project Overview

This project demonstrates a complete data analysis workflow in **R** using a student performance dataset. The analysis explores students' demographic characteristics, study habits, attendance, and academic performance through descriptive statistics, data visualization, correlation analysis, and simple linear regression.

The project was developed to demonstrate practical skills in data analysis, statistical modeling, and reproducible reporting using R.

---

## Project Objectives

The objectives of this project are to:

- Describe students' demographic characteristics.
- Summarize students' study habits and attendance.
- Analyze examination performance.
- Examine the relationship between study hours and examination scores.
- Build a simple linear regression model to evaluate the effect of study hours on examination performance.

---

## Technologies Used

- R
- RStudio
- readxl
- ggplot2

---

## Project Structure

```text
student/
│
├── data/
│   └── students.xlsx
│
├── outputs/
│   ├── figures/
│   ├── tables/
│   └── reports/
│
├── scripts/
│   └── main.R
│
├── README.md
├── .gitignore
└── student.Rproj
```

---

## Features

- Imports Excel datasets into R.
- Performs descriptive statistical analysis.
- Produces frequency distributions.
- Generates professional visualizations using **ggplot2**.
- Calculates the correlation between study hours and examination scores.
- Fits a simple linear regression model.
- Automatically exports tables and figures to the project folders.
- Organizes outputs for reproducibility and reporting.

---

## Sample Visualizations

### Gender Distribution

The figure below shows the distribution of students by gender in the dataset.

![Gender Distribution](outputs/figures/gender_distribution.png)

---

### Study Hours Histogram

The histogram illustrates the distribution of students' study hours.

![Study Hours Histogram](outputs/figures/study_hours_histogram.png)

---

### Study Hours vs Examination Score

The scatter plot below illustrates the relationship between study hours and examination scores. The fitted regression line indicates a positive linear relationship.

![Study Hours vs Examination Score](outputs/figures/study_hours_vs_exam_score.png)

---

## Key Findings

The analysis produced the following insights:

- The dataset contained no missing values.
- The student population was approximately balanced by gender.
- Study hours varied across students, with most students studying within a moderate range.
- A strong positive correlation was observed between study hours and examination scores.
- The regression model indicated that increased study hours were associated with higher examination performance.

---

## Output Files

Running the analysis automatically generates the following outputs.

### Tables

- `age_statistics.csv`
- `study_hours_statistics.csv`
- `attendance_statistics.csv`
- `exam_score_statistics.csv`

### Figures

- `gender_distribution.png`
- `study_hours_histogram.png`
- `study_hours_vs_exam_score.png`

All outputs are automatically saved in the `outputs` directory.

---

## How to Run the Project

1. Clone this repository.
2. Open the project in **RStudio**.
3. Install the required packages if they are not already installed.

```r
install.packages(c("readxl", "ggplot2"))
```

4. Open `scripts/main.R`.
5. Run the script.
6. View the generated tables and figures in the `outputs` folder.

---

## Future Improvements

Possible enhancements for future versions of this project include:

- Multiple linear regression analysis.
- Hypothesis testing (t-tests and ANOVA).
- Chi-square analysis.
- Interactive dashboards using Shiny.
- Automated report generation with R Markdown or Quarto.
- Additional data visualizations using the tidyverse ecosystem.

---

## Author

**Collince Ochieng**

Data Analyst | R Programmer | Python Automation Developer

GitHub:  https://github.com/Collince-Ochieng
