cluster_cols <- c(visit_cols, "time_in_hospital", "num_medications")

train_scaled <- scale(log1p(as.matrix(train[cluster_cols])))

# Use the training centre and scale for the test data.
test_scaled <- scale(
  log1p(as.matrix(test[cluster_cols])),
  center = attr(train_scaled, "scaled:center"),
  scale = attr(train_scaled, "scaled:scale")
)

set.seed(2076)
sample_rows <- sample.int(nrow(train), 1200)
sample_dist <- as.matrix(dist(train_scaled[sample_rows, ]))
candidate_k <- 2:5

fits <- lapply(candidate_k, function(k) {
  kmeans(train_scaled, centers = k, nstart = 10, iter.max = 100)
})

mean_silhouette <- function(groups, distances) {
  group_ids <- sort(unique(groups))
  group_sizes <- tabulate(match(groups, group_ids))
  group_sums <- rowsum(distances, groups, reorder = TRUE)
  group_means <- sweep(group_sums, 1, group_sizes, "/")
  
  own_group <- match(groups, group_ids)
  own_position <- cbind(own_group, seq_along(groups))
  own_mean <- group_sums[own_position] /
    pmax(group_sizes[own_group] - 1, 1)
  
  group_means[own_position] <- Inf
  nearest_mean <- apply(group_means, 2, min)
  scores <- (nearest_mean - own_mean) /
    pmax(own_mean, nearest_mean, .Machine$double.eps)
  scores[group_sizes[own_group] == 1] <- 0
  
  mean(scores)
}

silhouette_scores <- vapply(fits, function(fit) {
  mean_silhouette(fit$cluster[sample_rows], sample_dist)
}, numeric(1))

best_index <- which.max(silhouette_scores)
cluster_fit <- fits[[best_index]]

print(data.frame(k = candidate_k, silhouette = round(silhouette_scores, 3)))
print(c(selected_k = candidate_k[best_index]))

distances <- vapply(seq_len(nrow(cluster_fit$centers)), function(i) {
  rowSums(sweep(test_scaled, 2, cluster_fit$centers[i, ], "-")^2)
}, numeric(nrow(test)))

test$cluster <- max.col(-distances, ties.method = "first")

print(table(test$cluster))
print(aggregate(test[cluster_cols], list(cluster = test$cluster), mean))

cluster_rates <- aggregate(early ~ cluster, data = test, FUN = mean)
cluster_rates$early_readmission_pct <- round(100 * cluster_rates$early, 1)
print(cluster_rates[c("cluster", "early_readmission_pct")])