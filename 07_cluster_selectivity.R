library(factoextra)
# install.packages("NbClust")
# library(factoextra)
 library(NbClust)

# Normalize the data
normalized_data <- scale(dta_c[, c("sel_out2", "sel_trans2")])

# Set the desired number of clusters
desired_k <- 5

# Perform k-means clustering with the desired k
kmeans_result <- kmeans(normalized_data, centers = desired_k)

# Add cluster assignment to the original dataframe
dta_c$cluster <- as.factor(kmeans_result$cluster)

# Visualize the clusters using ggplot2
library(ggplot2)
# Precompute cluster labels
dta_c$Clusters <- ifelse(dta_c$cluster == 1, "Outliers",
                              ifelse(dta_c$cluster == 2, "High",
                                     ifelse(dta_c$cluster == 3, "Moderate high",
                                            ifelse(dta_c$cluster == 4, "Low",
                                                   ifelse(dta_c$cluster == 5, "Moderate low", NA)))))

# Visualize the clusters using ggplot2
# Visualize the clusters using ggplot2
clusters_map <- ggplot(dta_c, aes(x = sel_out2, y = sel_trans2, color = Clusters)) +
  geom_point(size = 3) +
  labs(title = "", x = "Outcome Selectivity", y = "Transition Selectivity") +
  theme_minimal() +
  scale_color_viridis_d() +
  geom_text(aes(label = ccode), size = 3, vjust = -1, show.legend = FALSE) +
  # Customize axis labels and reverse
  scale_x_reverse(labels = c("High", "Moderate", "Low"), breaks = c(15, 30, 50 )) +
  scale_y_reverse(labels = c("High", "Moderate", "Low"), breaks = c(15.5, 37, 58.5 )) +
  # Customize axis labels and reverse
  # Set equal aspect ratio to create a square plot
  coord_fixed(ratio = 0.75) +
  # Set background color
  theme(panel.background = element_rect(fill = "aliceblue"),
        panel.grid = element_blank())

clusters_map

# Save the plot
setwd("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/figures/country_level")
#ggsave("d33_clusters.png", plot = clusters_map, width = 6, height = 6, dpi = 300)

library(viridis)

vir_5 <- viridis(n = 5)

# Visualize SELECTIVITY AND RISKS

clusters_map_risk_trans2 <- ggplot(dta_c, aes(x = iseilow_trans2, y = sel_trans2)) +
  geom_point(color = "#440154", size = 3) +  # Hexadecimal color for viridis purple
  labs(title = "", x = "Risk of low ISEI", y = "Transition Selectivity") +
  theme_minimal() +
  geom_text(aes(label = ccode), size = 3, vjust = -1, show.legend = FALSE) +
  scale_y_reverse() +
  theme(panel.background = element_rect(fill = "aliceblue"),
        panel.grid = element_blank())

clusters_map_risk_trans2

# Save the plot
setwd("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/figures/country_level")

ggsave("d33_clusters_risk_trans2.png", plot = clusters_map_risk_trans2, width = 6, height = 6, dpi = 300)
       

# Visualize the clusters looking at risk and outcome selectivity
# Plot 2: geom_point in light green color
clusters_map_risk_out2 <- ggplot(dta_c, aes(x = iseilow_trans2, y = sel_out2)) +
  geom_point(color = "#77A61D", size = 3) +  # Hexadecimal color for viridis light green
  labs(title = "", x = "Risk of low ISEI", y = "Outcome Selectivity") +
  theme_minimal() +
  geom_text(aes(label = ccode), size = 3, vjust = -1, show.legend = FALSE) +
  theme(panel.background = element_rect(fill = "aliceblue"),
        panel.grid = element_blank())+ 
  scale_y_reverse() 
  
  
clusters_map_risk_out2


# Save the plot
setwd("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/figures/country_level")
ggsave("d33_clusters_risk_out2.png", plot = clusters_map_risk_out2, width = 6, height = 6, dpi = 300)

together <- clusters_map_risk_out2 + clusters_map_risk_trans2
together
ggsave("d33_clusters_together.png", plot = together, width = 12, height = 6, dpi = 300)


# Visualize the clusters using ggplot2
clusters_map_risk_out2 <- ggplot(dta_c, aes(x = ineq_isei_trans2, y = iseilow_trans2  )) +
  geom_point(size = 3) +
  labs(title = "", x = "Inequality", y = "Risk low ISEI") +
  theme_minimal() +
  scale_color_viridis_c() +
  geom_text(aes(label = ccode), size = 3, vjust = -1, show.legend = FALSE) +
  # Customize axis labels and reverse
  #scale_x_reverse(labels = c("High", "Moderate", "Low"), breaks = c(15, 30, 50 )) +
  #scale_y_reverse(labels = c("High", "Moderate", "Low"), breaks = c(16, 31, 46 )) +
  # Customize axis labels and reverse
  # Set equal aspect ratio to create a square plot
  #coord_fixed(ratio = 0.75) +
  # Set background color
  theme(panel.background = element_rect(fill = "aliceblue"),
        panel.grid = element_blank())

clusters_map_risk_out2

lm1 <- lm(ineq_isei_trans2 ~ iseilow_trans2, data=dta_c )

summary(lm1)

# Save the plot
setwd("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/figures/country_level")
ggsave("d33_clusters_risk_trans2.png", plot = clusters_map_risk
       , width = 6, height = 6, dpi = 300)
