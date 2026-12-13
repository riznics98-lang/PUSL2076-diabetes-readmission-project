set.seed(2076)
tie_break <- runif(nrow(test))

scores <- list(
  "Random selection" = runif(nrow(test)),
  "Previous inpatient visits" = test$number_inpatient,
  "Logistic regression" = lr_risk
)

capacities <- c(0.05, 0.10, 0.15, 0.20)

early <- test$early == 1
early_no_visits <- early & test$no_previous_visits

evaluate_strategy <- function(strategy, capacity) {
  slots <- floor(nrow(test) * capacity)
  selected <- head(order(-scores[[strategy]], tie_break), slots)
  
  captured <- sum(early[selected])
  captured_no_visits <- sum(early_no_visits[selected])
  
  data.frame(
    strategy = strategy,
    capacity_pct = 100 * capacity,
    follow_up_slots = slots,
    early_captured = captured,
    precision_pct = round(100 * captured / slots, 1),
    recall_pct = round(100 * captured / sum(early), 1),
    no_visit_early_captured = captured_no_visits,
    no_visit_recall_pct = round(
      100 * captured_no_visits / sum(early_no_visits), 1
    )
  )
}

results <- do.call(rbind, lapply(names(scores), function(strategy) {
  do.call(rbind, lapply(capacities, function(capacity) {
    evaluate_strategy(strategy, capacity)
  }))
}))

print(subset(results, capacity_pct == 10), row.names = FALSE)

dir.create("results", showWarnings = FALSE)
write.csv(results, "results/follow_up_comparison.csv", row.names = FALSE)

gains <- sapply(names(scores), function(strategy) {
  results$recall_pct[results$strategy == strategy]
})

plot_colors <- c("grey40", "orange3", "steelblue")

matplot(
  100 * capacities, gains,
  type = "b", pch = 1:3, lty = 1, col = plot_colors,
  ylim = c(0, max(gains) + 8),
  xlab = "Follow-up capacity (%)",
  ylab = "Early readmissions captured (%)"
)

legend(
  "topleft", legend = names(scores),
  col = plot_colors, pch = 1:3, lty = 1, bty = "n"
)