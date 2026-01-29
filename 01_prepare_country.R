library(dplyr)

# 1. Selectivity in Outcome Tertiary Education (%):
dta_c <- dta %>%
      group_by(country) %>%
      summarize(tert_edu_percent = mean(ted == 1, na.rm = TRUE) * 100)

table(dta$tert_edu_percent)

# 2. Selectivity in Transition (%):
dta <- dta %>%
  left_join(
    dta %>%
      filter(edu >= 3) %>%
      group_by(country) %>%
      summarize(transition_percent = mean(edu == 5, na.rm = TRUE) * 100),
    by = "country"
  )

table(dta$transition_percent)

# 3. Risk of Low ISEI for No Tertiary Education (%):
dta <- dta %>%
  left_join(
    dta %>%
      filter(edu >= 3) %>%
      group_by(country) %>%
      summarize(risk_low_isei_no_tert = mean(low_isei[edu %in% c(3, 4)] == 1, na.rm = TRUE) * 100),
    by = "country"
  )

table(dta$risk_low_isei_no_tert)

# 4. Risk of Low ISEI for Tertiary Educated Parents (%):
dta <- dta %>%
  left_join(
    dta %>%
      filter(edu >= 3 & p_ted == 1) %>%
      group_by(country) %>%
      summarize(risk_low_isei_ted_parents = mean(low_isei[edu %in% c(3, 4)] == 1, na.rm = TRUE) * 100),
    by = "country"
  )

table(dta$risk_low_isei_ted_parents)

# 5. Risk of Low ISEI for Non-Tertiary Educated Parents (%):
dta <- dta %>%
  left_join(
    dta %>%
      filter(edu >= 3 & p_ted == 0) %>%
      group_by(country) %>%
      summarize(risk_low_isei_noted_parents = mean(low_isei[edu %in% c(3, 4)] == 1, na.rm = TRUE) * 100),
    by = "country"
  )

table(dta$risk_low_isei_noted_parents)

# 6. Inequalities in Risk of Downward Mobility (%):
dta <- dta %>%
  left_join(
    dta %>%
      filter(edu >= 3 & edu < 5) %>%
      group_by(country) %>%
      summarize(inequality_risk_downward_mobility = 
                  (mean(low_isei[edu %in% c(3, 4) & p_ted == 1] == 1, na.rm = TRUE) - 
                     mean(low_isei[edu %in% c(3, 4) & p_ted == 0] == 1, na.rm = TRUE)) * 100),
    by = "country"
  )

table(dta$inequality_risk_downward_mobility)

# collapsing the data so we have at the region level:
collapsed_data <- dta %>%
  group_by(country, region) %>%
  summarise(across(c(inequality_risk_downward_mobility,
                     risk_low_isei,
                     risk_low_isei_no_tert,
                     risk_low_isei_ted_parents,
                     risk_low_isei_noted_parents,
                     tert_edu_percent,
                     transition_percent), mean, na.rm = TRUE))

setwd("~/Library/CloudStorage/OneDrive-UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/data")
write_dta(collapsed_data, "collapse_ess_mar.dta")

## can we do at NUTS1?
table(dta$region)
unique_regions <- unique(dta$region)
print(unique_regions)



summary_table1_55 <- dta2 %>%
  group_by(country) %>%
  summarise(
    N = n(),
    ted_min = min(ted, na.rm = TRUE),
    ted_max = max(ted, na.rm = TRUE),
    ted_mean = mean(ted, na.rm = TRUE),
    ted_sd = sd(ted, na.rm = TRUE),
    upper_min = min(upper, na.rm = TRUE),
    upper_max = max(upper, na.rm = TRUE),
    upper_mean = mean(upper, na.rm = TRUE),
    upper_sd = sd(upper, na.rm = TRUE),
    compul_min = min(notted, na.rm = TRUE),
    compul_max = max(notted, na.rm = TRUE),
    noted_mean = mean(notted, na.rm = TRUE),
    noted_sd = sd(notted, na.rm = TRUE),
    edu_min = min(edu, na.rm = TRUE),
    edu_max = max(edu, na.rm = TRUE),
    edu_mean = mean(edu, na.rm = TRUE),
    edu_sd = sd(edu, na.rm = TRUE),
    p_ted_min = min(p_ted, na.rm = TRUE),
    p_ted_max = max(p_ted, na.rm = TRUE),
    p_ted_mean = mean(p_ted, na.rm = TRUE),
    p_ted_sd = sd(p_ted, na.rm = TRUE)
  )
summary_table1_55


summary_table2_55 <- dta2 %>%
  group_by(nuts1) %>%
  summarise(
    N = n(),
    ted_min = min(ted, na.rm = TRUE),
    ted_max = max(ted, na.rm = TRUE),
    ted_mean = mean(ted, na.rm = TRUE),
    ted_sd = sd(ted, na.rm = TRUE),
    upper_min = min(upper, na.rm = TRUE),
    upper_max = max(upper, na.rm = TRUE),
    upper_mean = mean(upper, na.rm = TRUE),
    upper_sd = sd(upper, na.rm = TRUE),
    noted_min = min(notted, na.rm = TRUE),
    noted_max = max(notted, na.rm = TRUE),
    noted_mean = mean(notted, na.rm = TRUE),
    noted_sd = sd(notted, na.rm = TRUE),
    edu_min = min(edu, na.rm = TRUE),
    edu_max = max(edu, na.rm = TRUE),
    edu_mean = mean(edu, na.rm = TRUE),
    edu_sd = sd(edu, na.rm = TRUE),
    p_ted_min = min(p_ted, na.rm = TRUE),
    p_ted_max = max(p_ted, na.rm = TRUE),
    p_ted_mean = mean(p_ted, na.rm = TRUE),
    p_ted_sd = sd(p_ted, na.rm = TRUE)
  )
summary_table2_55


summary_table3_55 <- dta2 %>%
  group_by(nuts1) %>% filter(edu>=3) %>%
  summarise(
    N = n(),
    ted_min = min(ted, na.rm = TRUE),
    ted_max = max(ted, na.rm = TRUE),
    ted_mean = mean(ted, na.rm = TRUE),
    ted_sd = sd(ted, na.rm = TRUE),
    upper_min = min(upper, na.rm = TRUE),
    upper_max = max(upper, na.rm = TRUE),
    upper_mean = mean(upper, na.rm = TRUE),
    upper_sd = sd(upper, na.rm = TRUE),
    noted_min = min(notted, na.rm = TRUE),
    noted_max = max(notted, na.rm = TRUE),
    noted_mean = mean(notted, na.rm = TRUE),
    noted_sd = sd(notted, na.rm = TRUE),
    edu_min = min(edu, na.rm = TRUE),
    edu_max = max(edu, na.rm = TRUE),
    edu_mean = mean(edu, na.rm = TRUE),
    edu_sd = sd(edu, na.rm = TRUE),
    p_ted_min = min(p_ted, na.rm = TRUE),
    p_ted_max = max(p_ted, na.rm = TRUE),
    p_ted_mean = mean(p_ted, na.rm = TRUE),
    p_ted_sd = sd(p_ted, na.rm = TRUE)
  )
summary_table3_55
summary_tables <- list(Sheet1 = summary_table1, Sheet2 = summary_table2, 
                       Sheet3 = summary_table3,
                       Sheet4 = summary_table1_55, 
                       Sheet5 = summary_table2_55, 
                       Sheet6 = summary_table3_55)



library(writexl)
write_xlsx(summary_tables, path = "summary_tables3.xlsx")

table(dta$region)


# 1. Selectivity in Outcome Tertiary Education (%):
dta <- dta %>%
  left_join(
    dta %>%
      group_by(country) %>%
      summarize(tert_edu_percent = mean(ted == 1, na.rm = TRUE) * 100),
    by = "country"
  )

table(dta$tert_edu_percent)

# 2. Selectivity in Transition (%):
dta <- dta %>%
  left_join(
    dta %>%
      filter(edu >= 3) %>%
      group_by(country) %>%
      summarize(transition_percent = mean(edu == 5, na.rm = TRUE) * 100),
    by = "country"
  )

table(dta$transition_percent)

# 3. Risk of Low ISEI for No Tertiary Education (%):
dta <- dta %>%
  left_join(
    dta %>%
      filter(edu >= 3) %>%
      group_by(country) %>%
      summarize(risk_low_isei_no_tert = mean(low_isei[edu %in% c(3, 4)] == 1, na.rm = TRUE) * 100),
    by = "country"
  )

table(dta$risk_low_isei_no_tert)

# 4. Risk of Low ISEI for Tertiary Educated Parents (%):
dta <- dta %>%
  left_join(
    dta %>%
      filter(edu >= 3 & p_ted == 1) %>%
      group_by(country) %>%
      summarize(risk_low_isei_ted_parents = mean(low_isei[edu %in% c(3, 4)] == 1, na.rm = TRUE) * 100),
    by = "country"
  )

table(dta$risk_low_isei_ted_parents)

# 5. Risk of Low ISEI for Non-Tertiary Educated Parents (%):
dta <- dta %>%
  left_join(
    dta %>%
      filter(edu >= 3 & p_ted == 0) %>%
      group_by(country) %>%
      summarize(risk_low_isei_noted_parents = mean(low_isei[edu %in% c(3, 4)] == 1, na.rm = TRUE) * 100),
    by = "country"
  )

table(dta$risk_low_isei_noted_parents)

# 6. Inequalities in Risk of Downward Mobility (%):
dta <- dta %>%
  left_join(
    dta %>%
      filter(edu >= 3 & edu < 5) %>%
      group_by(country) %>%
      summarize(inequality_risk_downward_mobility = 
                  (mean(low_isei[edu %in% c(3, 4) & p_ted == 1] == 1, na.rm = TRUE) - 
                     mean(low_isei[edu %in% c(3, 4) & p_ted == 0] == 1, na.rm = TRUE)) * 100),
    by = "country"
  )

table(dta$inequality_risk_downward_mobility)

# collapsing the data so we have at the region level:
collapsed_data <- dta %>%
  group_by(country, region) %>%
  summarise(across(c(inequality_risk_downward_mobility,
                     risk_low_isei,
                     risk_low_isei_no_tert,
                     risk_low_isei_ted_parents,
                     risk_low_isei_noted_parents,
                     tert_edu_percent,
                     transition_percent), mean, na.rm = TRUE))

setwd("~/Library/CloudStorage/OneDrive-UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/data")
write_dta(collapsed_data, "collapse_ess_mar.dta")
## can we do at NUTS1?
table(dta$region)
unique_regions <- unique(dta$region)
print(unique_regions)