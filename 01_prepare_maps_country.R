# Import data ---- ESS data
library(haven)
#install.packages("dplyr")
library(dplyr)
library(tidyverse)
ess_mar <- read_dta("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/ess_mar.dta")
dta <- ess_mar

# Now we do harmonization to NUTS1:

dta <- dta %>%
  mutate(nuts1 = substr(region, 1, 3))

dta <- dta %>%
  mutate(ccode = substr(region, 1, 2))

dta <- dta %>% 
  mutate(
    ccode = case_when(
      country == 7 ~ "DK",
      country == 5 ~ "CZ",
      country == 11 ~ "FI",
      country == 12 ~ "FR",
      country == 13 ~ "HU",
      country == 14 ~ "IE",
      country == 19 ~ "NO",
      country == 24 ~ "SK",
      TRUE ~ ccode))# Use the existing 'region' value as a default
  

table(dta$ccode, dta$country)




table(dta$ccode,dta$country)


# We keep those at their first labour market years:
dta <- dta %>% filter(agea>=30 & agea<=55) 


# -------------------------------------------------------------- Education 
dta <- dta %>% mutate(p_ted = ifelse(p_uni >=2, 1,0))

summary(dta$edu_resp) # note that there are missing which should be missing... but 778899

dta <- dta %>%
  mutate(edu = if_else(edu_resp <= 5, edu_resp, NA_real_))

summary(dta$edu) # great
table(dta$edu)

dta <- dta%>%mutate(ted = if_else(edu == 5, 1, 0),
                    upper = if_else(edu == 3 | edu == 4 | edu==5 ,1,0),
                    compul = if_else(edu<3, 1,0)) ## better this way, then restrict samples for maps.

dta <- dta %>%
  mutate(fail_trans2 = ifelse(edu %in% c(3, 4), 1, ifelse(edu == 5, 0, NA)),
         fail_trans1 = ifelse(edu %in% c(1, 2), 1, ifelse(edu %in% c(3, 4, 5), 0, NA)))
# -------------------------------------------------------------- Employment 
dta <- dta %>%
  mutate(unemployed_12 = case_when(
    uemp12m == 1 ~ 1,
    uemp12m %in% c(6:8) ~ NA_integer_,
    uemp12m == 2 ~ 0,
    TRUE ~ 0
  ))

summary(dta$unemployed_12)
table(dta$unemployed_12, dta$essround) ## all rounds


# Unemployed and seeking for a period more than 3 months
dta <- dta %>%
  mutate(unemployed_3 = case_when(
    uemp3m == 1 ~ 1,
    uemp3m == 2 ~ 0,
    TRUE ~ NA_integer_
  ))
summary(dta$unemployed_3)

table(dta$unemployed_3, dta$essround) ## all rounds
table(dta$unemployed_3) 

# Unemployed for 5 years
dta <- dta %>%
  mutate(unemployed_5y = case_when(
    uemp5yr == 1 ~ 1,
    uemp5yr == 2 ~ NA_integer_,
    TRUE ~ 0
  ))


table(dta$unemployed_5y)
summary(dta$unemployed_5y) # loads of missingness
table(dta$unemployed_5y, dta$essround) ## all rounds

table(dta$uempla)

dta <- dta %>%
  mutate(unemployed = case_when(
    uempla == 1 ~ 1,
    uempli == 1 ~ 1,
    TRUE ~ 0
  ))

table(dta$unemployed)


# .------------------------------------------------------- Now risk of low isei:
dta <- dta %>%
  group_by(ccode) %>%
  mutate(
    tertile_isei = ntile(isei_r, 3),
    low_isei = as.numeric(tertile_isei == 1),
    risk_low_isei = mean(low_isei, na.rm = TRUE) * 100)

dta$edu

dtf <- dta %>% 
  filter(!is.na(p_ted) & !is.na(edu) & !is.na(low_isei))

# -------------------------------------------------------- Now we create country dta
table(dta$ted)
table(dta$upper)
table(dta$edu)
table(dta$fail_trans1)
table(dta$fail_trans2)

# 1. Selectivity in Outcome Tertiary Education (%):
dta_c <- dtf %>%
      group_by(ccode) %>%
      summarize(sel_out2 = mean(ted == 1, na.rm = TRUE) * 100,
                sel_out1 = mean(upper == 1, na.rm = TRUE) * 100,
                compulsory = mean(compul == 1, na.rm= TRUE) * 100,
                isei = mean(isei_r),
                p_ted = mean(p_ted),
                gender = mean(gender),
                cohort_1= mean(cohort==1, na.rm=TRUE)*100,
                cohort_2= mean(cohort==2, na.rm=TRUE)*100,
                cohort_3= mean(cohort==3, na.rm=TRUE)*100,
                cohort_4= mean(cohort==4, na.rm=TRUE)*100,
                cohort_5= mean(cohort==5, na.rm=TRUE)*100,
                cohort_6= mean(cohort==6, na.rm=TRUE)*100,
                cohort_7= mean(cohort==7, na.rm=TRUE)*100,
                age = mean(agea),
                migration = mean(migrant_origin==1, na.rm=TRUE)*100,
                total_obs_ccode = n())
dta_c <- dta_c %>%
  left_join(
    dtf %>%
      filter(low_isei==1) %>%
      group_by(ccode) %>%
      summarize(lowiseic = mean(isei_r)),
    by = "ccode"
  )


# 2. Selectivity in Transition (%):
dta_c <- dta_c %>%
  left_join(
    dtf %>%
      filter(edu >= 3) %>%
      group_by(ccode) %>%
      summarize(sel_trans2 = mean(edu == 5, na.rm = TRUE) * 100),
    by = "ccode")

dta_c <- dta_c %>%
  left_join(
    dtf %>%
      filter(edu <= 4) %>%
      group_by(ccode) %>%
      summarize(sel_trans1 = mean(edu==3 | edu==4, na.rm = TRUE) * 100),
    by = "ccode")


# 3. Risk of Low ISEI fails trans 1:
dta_c <- dta_c %>%
  left_join(
    dtf %>%
      group_by(ccode) %>%
      summarize(iseilow_trans1 = mean(low_isei[edu %in% c(1, 2)] == 1, na.rm = TRUE) * 100),
                by = "ccode")
    
dta_c <- dta_c %>%
  left_join(
    dtf %>%
      filter(edu <= 5 & p_ted == 1) %>%
      group_by(ccode) %>%
      summarize(iseilow_trans1_ted = mean(low_isei[edu %in% c(1, 2)] == 1, na.rm = TRUE) * 100),
    by = "ccode")

dta_c <- dta_c %>%
  left_join(
    dtf %>%
      filter(edu <= 5 & p_ted == 0) %>%
      group_by(ccode) %>%
      summarize(iseilow_trans1_noted = mean(low_isei[edu %in% c(1, 2)] == 1, na.rm = TRUE) * 100),
    by = "ccode"
  )


# 4. Risk of Low ISEI/unemployment fails trans 2:
dta_c <- dta_c %>%
  left_join(
    dtf %>%
      filter(edu >= 3 ) %>%
      group_by(ccode) %>%
      summarize(iseilow_trans2 = mean(low_isei[edu %in% c(3, 4)] == 1, na.rm = TRUE) * 100),
    by = "ccode"
  )




dta_c <- dta_c %>%
  left_join(
    dtf %>%
      filter(edu >= 3 & p_ted == 1) %>%
      group_by(ccode) %>%
      summarize(iseilow_trans2_ted = mean(low_isei[edu %in% c(3, 4)] == 1, na.rm = TRUE) * 100),
    by = "ccode"
  )

dta_c <- dta_c %>%
  left_join(
    dtf %>%
      filter(edu >= 3 & p_ted == 0) %>%
      group_by(ccode) %>%
      summarize(iseilow_trans2_noted = mean(low_isei[edu %in% c(3, 4)] == 1, na.rm = TRUE) * 100),
    by = "ccode"
  )

dta_c <- dta_c %>%
  left_join(
    dtf %>%
      filter(edu ==5 ) %>%
      group_by(ccode) %>%
      summarize(iseilow_ted = mean(low_isei, na.rm = TRUE) * 100),
    by = "ccode"
  )

dta_c <- dta_c %>%
  left_join(
    dtf %>%
      filter(edu ==5 & p_ted==0 ) %>%
      group_by(ccode) %>%
      summarize(iseilow_ted_noted = mean(low_isei, na.rm = TRUE) * 100),
    by = "ccode"
  )

dta_c <- dta_c %>%
  left_join(
    dtf %>%
      filter(edu ==5 & p_ted == 1) %>%
      group_by(ccode) %>%
      summarize(iseilow_ted_ted = mean(low_isei, na.rm = TRUE) * 100),
    by = "ccode"
  )


# 5. Inequalities in transitions:

dta_c <- dta_c %>% mutate(ineq_isei_trans1 = 
                  iseilow_trans1_noted - iseilow_trans1_ted)

dta_c <- dta_c %>% mutate(ineq_isei_trans2 = 
                            iseilow_trans2_noted - iseilow_trans2_ted)


dta_c <- dta_c %>% mutate(ineq_isei_ted = 
                            iseilow_ted_noted - iseilow_ted_ted)


setwd("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/data")
write_dta(dta_c, "maps_country.dta")
write_csv(dta_c, "maps_country.csv")

library(writexl)
# Write the data to an Excel file
write_xlsx(dta_c, "maps_country.xlsx")


it <- dta %>% filter(ccode=="IT")
table(it$ted, it$p_ted)
table(it$upper==1, it$p_ted)
dta$cohort

