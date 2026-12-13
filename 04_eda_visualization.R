visit_table <- table(
  no_previous_visits = home$no_previous_visits,
  early_readmission = home$early
)

visit_summary <- data.frame(
  group = c("Any recorded visits", "No recorded visits"),
  encounters = as.integer(rowSums(visit_table)),
  early_readmissions = as.integer(visit_table[, "1"])
)

visit_summary$rate_pct <- round(
  100 * visit_summary$early_readmissions / visit_summary$encounters, 1
)

print(visit_summary, row.names = FALSE)

bars <- barplot(
  visit_summary$rate_pct,
  names.arg = visit_summary$group,
  col = c("steelblue", "orange"),
  ylim = c(0, max(visit_summary$rate_pct) * 1.25),
  ylab = "30-day readmission rate (%)",
  main = "Readmission by recorded previous visits"
)

text(
  x = bars,
  y = visit_summary$rate_pct,
  labels = paste0(visit_summary$rate_pct, "%"),
  pos = 3
)