# ===========================================
# Student Performance Analysis
# ===========================================

# Author: Collince Ochieng
cat("Analysis Date:", Sys.Date(), "\n")

# Load Packages

library(readxl)
library(ggplot2)

options(scipen = 999)

# ===========================================
# Custom Functions
# ===========================================

descriptive_stats <- function(x) {
  data.frame(
    Mean = round(mean(x, na.rm = TRUE), 2),
    Median = round(median(x, na.rm = TRUE), 2),
    Minimum = round(min(x, na.rm = TRUE), 2),
    Maximum = round(max(x, na.rm = TRUE), 2),
    SD = round(sd(x, na.rm = TRUE), 2)
  )
}

save_descriptive_stats <- function(x, variable_name) {
  
  stats <- descriptive_stats(x)
  
  print(stats)
  
  write.csv(
    stats,
    file.path(
      "outputs",
      "tables",
      paste0(variable_name, "_statistics.csv")
  
    ),
    row.names = FALSE
  )
  
}

# Import Dataset

students <- read_excel(file.path("data", "students.xlsx"))

# Initial Data Inspection

# View(students)
head(students)
str(students)
summary(students)
dim(students)
names(students)
sum(is.na(students))

# ===========================================
# Objective 1: Describe the Demographic Characteristics
# ===========================================

table(students$Gender)
prop.table(table(students$Gender)) * 100

table(students$Age)
save_descriptive_stats(students$Age, "age")



barplot(
  table(students$Gender),
  main = "Distribution of Students by Gender",
  xlab = "Gender",
  ylab = "Number of Students",
  col = c("skyblue", "pink")
)

gender_plot <- ggplot(data = students, aes(x = Gender, fill = Gender)) +
  geom_bar() +
  scale_fill_manual(values = c(
    "Male" = "steelblue",
    "Female" = "hotpink"
  )) +
  labs(
    title = "Distribution of Students by Gender",
    x = "Gender",
    y = "Number of Students"
  )

ggsave(
  filename = file.path("outputs", "figures", "gender_distribution.png"),
  plot = gender_plot,
  width = 6,
  height = 4,
  dpi = 300
)

gender_plot

# ===========================================
# Objective 2: Describe Students' Study Habits
# ===========================================

save_descriptive_stats(students$StudyHours, "study_hours")
save_descriptive_stats(students$Attendance, "attendance")


study_hours_plot <- ggplot(students, aes(x = StudyHours)) +
  geom_histogram(binwidth = 1, fill = "steelblue", color = "black") +
  labs(
    title = "Distribution of Study Hours",
    x = "Study Hours",
    y = "Number of Students"
  )

ggsave(
  filename = file.path("outputs", "figures", "study_hours_histogram.png"),
  plot = study_hours_plot,
  width = 6,
  height = 4,
  dpi = 300
)

study_hours_plot








# ===========================================
# Objective 3: Academic Performance
# ===========================================

save_descriptive_stats(students$ExamScore, "exam_score")

# ===========================================
# Relationship Analysis
# ===========================================

cor(students$StudyHours, students$ExamScore)

study_exam_plot <- ggplot(
  students,
  aes(x = StudyHours, y = ExamScore)
) +
  geom_point(size = 3, color = "steelblue") +
  geom_smooth(method = "lm", se = FALSE, color = "red") +
  labs(
    title = "Study Hours vs Exam Score",
    x = "Study Hours",
    y = "Exam Score"
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(
      hjust = 0.5,
      size = 16,
      face = "bold"
    ),
    axis.title = element_text(size = 12),
    axis.text = element_text(size = 10)
  )
ggsave(
  filename = file.path("outputs", "figures", "study_hours_vs_exam_score.png"),
  plot = study_exam_plot,
  width = 6,
  height = 4,
  dpi = 300
)

study_exam_plot

# ===========================================
# Regression Analysis
# ===========================================

study_exam_model <- lm(ExamScore ~ StudyHours, data = students)

summary(study_exam_model)

cat("\n")
cat("=====================================\n")
cat("Analysis completed successfully.\n")
cat("Outputs saved in the outputs folder.\n")
cat("=====================================\n")