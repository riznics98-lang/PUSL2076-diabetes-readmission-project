home$early <- as.integer(home$readmitted == "<30")
home$no_previous_visits <- rowSums(home[visit_cols]) == 0
home$lab_tests_per_day <- home$num_lab_procedures / home$time_in_hospital
home$age <- factor(home$age)

predictors <- c(
  visit_cols, "time_in_hospital", "num_medications",
  "number_diagnoses", "lab_tests_per_day", "age"
)

print(table(
  no_previous_visits = home$no_previous_visits,
  early_readmission = home$early
))