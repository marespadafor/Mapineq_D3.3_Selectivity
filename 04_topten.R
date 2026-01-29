setwd("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/figures")
# Filter the dataset for individuals who fail
failed_data <- dta %>% filter(fail_trans2 == 1)

# Group by p_ted and isco_r, count occurrences, and arrange in descending order
occupation_counts <- failed_data %>%
  group_by(p_ted, isco_r) %>%
  filter(!is.na(isco_r)) %>%  # Exclude NA values in occupation code
  summarise(count = n()) %>%
  arrange(desc(count))

# Get the top 10 occupations for each group (with and with TED parents)
top_occupations_with_ted <- occupation_counts %>%
  filter(p_ted == 1) %>%
  mutate(percentage = (count / sum(count)) * 100) %>%
  head(20) 

top_occupations_without_ted <- occupation_counts %>%
  filter(p_ted == 0) %>%
  mutate(percentage = (count / sum(count)) * 100) %>%
  head(20) 

# Print the results
cat("Top 20 occupations for individuals who fail with TED parents:\n")
print(top_occupations_with_ted)
print("Top 20 occupations for individuals who fail without TED parents:")
print(top_occupations_without_ted)

library(openxlsx)

# Create a new workbook
wb <- createWorkbook()

# Add the top_occupations_with_ted data frame to the first sheet
addWorksheet(wb, "With TED")
writeData(wb, "With TED", top_occupations_with_ted)

# Add the top_occupations_without_ted data frame to the second sheet
addWorksheet(wb, "Without TED")
writeData(wb, "Without TED", top_occupations_without_ted)

# Save the workbook to Excel
saveWorkbook(wb, "top_occupations3.xlsx")

