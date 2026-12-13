

diabetes <- read.csv("diabetic_data.csv",
                     na.strings = c("NA", "?"))



print(dim(diabetes))



print(names(diabetes))



str(diabetes)


print(head(diabetes))



print(length(unique(diabetes$patient_nbr)))



print(anyDuplicated(diabetes$encounter_id))



missing_values <- colSums(is.na(diabetes))

print(sort(missing_values, decreasing = TRUE))



print(table(diabetes$readmitted, useNA = "ifany"))


visit_cols <- c("number_inpatient",
                "number_outpatient",
                "number_emergency")

print(summary(diabetes[visit_cols]))




