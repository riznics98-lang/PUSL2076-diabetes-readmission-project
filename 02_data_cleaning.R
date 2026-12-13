home <- subset(
  diabetes,
  discharge_disposition_id == 1 &
    readmitted %in% c("<30", ">30", "NO")
)

check_cols <- c(
  "encounter_id", "patient_nbr", "readmitted", "age",
  "time_in_hospital", "num_lab_procedures", "num_medications",
  "number_diagnoses", visit_cols
)

stopifnot(
  !anyNA(home[check_cols]),
  anyDuplicated(home$encounter_id) == 0,
  all(home$time_in_hospital > 0),
  all(as.matrix(home[visit_cols]) >= 0)
)

print(c(
  total_encounters = nrow(diabetes),
  home_discharge_encounters = nrow(home)
))

print(table(home$readmitted))
