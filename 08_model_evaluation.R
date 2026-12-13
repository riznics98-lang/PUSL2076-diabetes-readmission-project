actual <- test$early
positive_count <- sum(actual)
negative_count <- length(actual) - positive_count

risk_ranks <- rank(lr_risk, ties.method = "average")

roc_auc <- (
  sum(risk_ranks[actual == 1]) - positive_count * (positive_count + 1) / 2
) / (positive_count * negative_count)

sorted_rows <- order(lr_risk, decreasing = TRUE)
sorted_risk <- lr_risk[sorted_rows]
cutoffs <- c(which(diff(sorted_risk) != 0), length(sorted_risk))

true_positives <- cumsum(actual[sorted_rows])[cutoffs]
recall <- true_positives / positive_count
precision <- true_positives / cutoffs

average_precision <- sum(diff(c(0, recall)) * precision)

evaluation <- c(
  ROC_AUC = roc_auc,
  Average_precision = average_precision,
  Test_readmission_rate = mean(actual)
)

print(round(evaluation, 3))