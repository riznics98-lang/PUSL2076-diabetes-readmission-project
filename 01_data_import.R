diabetes <- read.csv("diabetic_data.csv", na.strings = c("NA", "?"))


dim(diabetes)
table(diabetes$readmitted, useNA = "ifany")
