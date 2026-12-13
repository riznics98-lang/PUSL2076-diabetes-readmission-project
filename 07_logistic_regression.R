lr_formula <- reformulate(predictors, response = "early")
model_data <- rbind(train, validation)

lr <- glm(lr_formula, data = model_data, family = binomial())
lr_risk <- predict(lr, newdata = test, type = "response")

stopifnot(
  lr$converged,
  length(lr_risk) == nrow(test),
  all(is.finite(lr_risk)),
  all(lr_risk >= 0 & lr_risk <= 1)
)

print(c(
  model_encounters = nrow(model_data),
  test_predictions = length(lr_risk)
))

print(summary(lr_risk))