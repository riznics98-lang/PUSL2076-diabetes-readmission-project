set.seed(2076)

patient_ids <- sample(unique(home$patient_nbr))
n_patients <- length(patient_ids)

train_end <- floor(0.60 * n_patients)
validation_end <- floor(0.80 * n_patients)

train_ids <- patient_ids[seq_len(train_end)]
validation_ids <- patient_ids[seq.int(train_end + 1, validation_end)]
test_ids <- patient_ids[seq.int(validation_end + 1, n_patients)]

train <- home[home$patient_nbr %in% train_ids, ]
validation <- home[home$patient_nbr %in% validation_ids, ]
test <- home[home$patient_nbr %in% test_ids, ]

stopifnot(
  anyDuplicated(c(train_ids, validation_ids, test_ids)) == 0,
  nrow(train) + nrow(validation) + nrow(test) == nrow(home)
)

print(data.frame(
  split = c("Train", "Validation", "Test"),
  encounters = c(nrow(train), nrow(validation), nrow(test)),
  early_readmissions = c(sum(train$early), sum(validation$early), sum(test$early))
))