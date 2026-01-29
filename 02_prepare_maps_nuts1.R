# -------------------------------------------------------- Now we create nuts1 dta
setwd("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/data")
dta_nuts1 <- dta  %>%
  group_by(nuts1) %>%
  filter(edu>=3) %>%
  mutate(total_obs_nuts1 = n()) %>%
  ungroup()

table(dta_nuts1$total_obs_nuts1)


#dtf <- dta %>% filter(total_obs_nuts1>=500)

# 1. Selectivity in Outcome Tertiary Education (%):
dta_nuts1 <- dta_nuts1 %>% filter(total_obs_nuts1>=500)

dta_nuts1 <- dta %>% 
  group_by(nuts1) %>%
  summarize(sel_out2 = mean(ted == 1, na.rm = TRUE) * 100,
            sel_out1 = mean(upper == 1, na.rm = TRUE) * 100,
            total_obs_nuts1 = n())

# 2. Selectivity in Transition (%):
dta_nuts1 <- dta_nuts1 %>%
  left_join(
    dta %>%
      filter(edu >= 3) %>%
      group_by(nuts1) %>%
      summarize(sel_trans2 = mean(edu == 5, na.rm = TRUE) * 100),
    by = "nuts1"
  )


# 4. Risk of Low ISEI/unemployment fails trans 2:

dta_nuts1 <- dta_nuts1 %>%
  left_join(
    dta %>%
      filter(edu %in% c(3, 4) & p_ted == 1 & !is.na(low_isei)) %>%
      group_by(nuts1) %>%
      summarize(
        iseilow_trans2_ted = mean(low_isei == 1) * 100,
        count_ted = n()
      ),
    by = "nuts1"
  ) %>%
  left_join(
    dta %>%
      filter(edu %in% c(3, 4) & p_ted == 0 & !is.na(low_isei)) %>%
      group_by(nuts1) %>%
      summarize(
        iseilow_trans2_noted = mean(low_isei == 1) * 100,
        count_noted = n()
      ),
    by = "nuts1"
  )
dta_nuts1 <- dta_nuts1 %>%
  left_join(
    dta %>%
      filter(edu <= 4 & p_ted == 1) %>%
      group_by(nuts1) %>%
      summarize(iseilow_trans1_ted = mean(low_isei[edu %in% c(1, 2)] == 1, na.rm = TRUE) * 100),
    by = "nuts1")

dta_nuts1 <- dta_nuts1 %>%
  left_join(
    dta %>%
      filter(edu <= 4 & p_ted == 0) %>%
      group_by(nuts1) %>%
      summarize(iseilow_trans1_noted = mean(low_isei[edu %in% c(1, 2)] == 1, na.rm = TRUE) * 100),
    by = "nuts1"
  )



# 5. Inequalities in transitions:

dta_nuts1 <- dta_nuts1 %>% mutate(ineq_isei_trans2 = 
                            iseilow_trans2_noted - iseilow_trans2_ted,
                            ineq_isei_trans1= iseilow_trans1_noted - iseilow_trans1_ted)

dta_nuts1 <- dta_nuts1 %>% filter(total_obs_nuts1>=500)
dta_nuts1$count_ted

write_dta(dta_nuts1, "maps_nuts1.dta")
write_excel_csv(dta_nuts1, "maps_nuts1.csv")
library(writexl)
# Write the data to an Excel file
write_xlsx(dta_nuts1, "maps_nuts1.xlsx")



