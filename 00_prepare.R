# Library ----
library(tidyverse)
library(patchwork)
library(sf)
library(eurostat)
library(rnaturalearth)
library(corrplot)
library(haven)
library(sf)
library(Hmisc)

library(flextable)
library(writexl)
#install.packages("skimr")
library(skimr)
library(dplyr)


# Import data ---- ESS data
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
      TRUE ~ ccode  # Use the existing 'region' value as a default
    )
  )

table(dta$ccode, dta$nuts1)


dta <- dta %>%
  group_by(country) %>%
  mutate(total_obs_ccode = n()) %>%
  ungroup()

table(dta$country,dta$total_obs_ccode)


# We keep those at their first labour market years:
dta <- dta %>% filter(agea>=30 & agea<=55) 


# -------------------------------------------------------------- Education 
dta <- dta %>% mutate(p_ted = ifelse(p_uni >=2, 1,0))

summary(dta$edu_resp) # note that there are missing which should be missing... but 778899

dta <- dta %>%
  mutate(edu = if_else(edu_resp <= 5, edu_resp, NA_real_))

summary(dta$edu) # great


dta <- dta%>%mutate(ted = if_else(edu == 5, 1, 0),
                   upper = if_else(edu == 3 | edu == 4 ,1,0),
                   compul = if_else(edu<3, 1,0)) ## better this way, then restrict samples for maps.
dta <- dta %>% mutate(fail_trans2 = ifelse(edu==3 | edu==4, 1, ifelse(edu==5,0,"NA")))
dta <- dta %>% mutate(fail_trans1 = ifelse(edu==3 | edu==4, 0, ifelse(edu==1 | edu==2,0,"NA")))

# -------------------------------------------------------------- Employment 
# UNEMPLOYMENT VARIABLE
dta <- dta %>%
  mutate(unemployed = case_when(
    empl == 3 ~ 1,
    empl %in% c(1, 2) ~ 0,
    TRUE ~ NA_integer_
  ))

summary(dta$unemployed) # this ones is for nothing basically
table(dta$unemployed, dta$essround)
# Any period of unemployment and work-seeking lasting 12 months or more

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

# Unemployed for 5 years
dta <- dta %>%
  mutate(unemployed_5y = case_when(
    uemp5yr == 1 ~ 1,
    uemp5yr == 2 ~ NA_integer_,
    TRUE ~ 0
  ))


table(dta$unemployed_5y)
summary(dta$unemployed_5y)
table(dta$unemployed_5y, dta$essround) ## all rounds

# Any spell of unemployment between 3 months / 12 months


summary(dta$unemployed_12)
summary(dta$unemployed_3)
summary(dta$uspell)

# Working for own family business (emplrel == 3)
dta <- dta %>%
  mutate(
    f_self = case_when(
      emprf14 == 2 ~ 1,
      emprf14 %in% c(1, 3, 4) ~ 0,
      TRUE ~ NA_integer_
    ),
    m_self = case_when(
      emprm14 == 2 ~ 1,
      emprm14 %in% c(1, 3, 4) ~ 0,
      TRUE ~ NA_integer_
    )
  )

table(dta$emplrel)

# Now risk of low isei:
dta <- dta %>%
  group_by(country) %>%
  mutate(
    tertile_isei = ntile(isei_r, 3),
    low_isei = as.numeric(tertile_isei == 1),
    risk_low_isei = mean(low_isei, na.rm = TRUE) * 100
  )


dta1 <- dta %>% filter(edu==1 | edu==2 | edu== 3 | edu==4) # not tertiary edu

dta1 <- dta1 %>% mutate(fail_trans = case_when(
                edu == 1 | edu == 2 ~ 1,
                edu == 3 | edu== 4 ~ 0,
                TRUE ~ NA_integer_))

dta2 <- dta %>% filter(edu==5 | edu== 3 | edu==4) # at least upper sec

dta2 <- dta2 %>% mutate(fail_trans2 = case_when(
  edu == 4 | edu == 3 ~ 1,
  edu == 5  ~ 0,
  TRUE ~ NA_integer_))


# -------------------------------------------------------------- Summary stats 

# Create a function to generate summary tables
generate_summary_table <- function(data, group_var) {
  summary_table <- data %>%
    group_by(across(all_of(group_var))) %>%
    summarise(
      N = n(),
      across(starts_with(c("ted", "upper", "compul", "p_ted", "low_isei")), 
             list(
               Mean = ~mean(., na.rm = TRUE), 
               SD = ~sd(., na.rm = TRUE), 
               Min = ~min(., na.rm = TRUE), 
               Max = ~max(., na.rm = TRUE)
             ))
    )
  
  return(summary_table)
}


# Generate summary tables for country and nuts1
summary_country <- generate_summary_table(dta, "country")
summary_nuts1 <- generate_summary_table(dta, "nuts1")

summary_country_trans1 <- generate_summary_table(dta1, "country")
summary_nuts1_trans1 <- generate_summary_table(dta1, "nuts1")

summary_country_trans2 <- generate_summary_table(dta2, "country")
summary_nuts1_trans2 <- generate_summary_table(dta2, "nuts1")

## Now for those who have parents with TED 
dta1_ted <- dta1 %>% filter(p_ted==1)
dta2_ted <- dta2 %>% filter(p_ted==1)

# and those with no ted
dta1_noted <- dta1 %>% filter(p_ted==0)
dta2_noted <- dta2 %>% filter(p_ted==0)

# now their summaries:
summary_country_trans1_ted <- generate_summary_table(dta1_ted, "country")
summary_country_trans1_noted <- generate_summary_table(dta1_noted, "country")

summary_country_trans2_ted <- generate_summary_table(dta2_ted, "country")
summary_country_trans2_noted <- generate_summary_table(dta2_noted, "country")

# Create a new variable 'total_obs_nuts1'
dta <- dta %>%
  group_by(nuts1) %>%
  mutate(total_obs_nuts1 = n()) %>%
  ungroup()

dtf <- dta %>% filter(total_obs_nuts1>=500)

dtf <- dtf %>% filter(nuts1!="")

dtf1 <- dtf %>% filter(edu==1 | edu==2 | edu== 3 | edu==4) # not tertiary edu

dtf1 <- dtf1 %>% mutate(fail_trans = case_when(
  edu == 1 | edu == 2 ~ 1,
  edu == 3 | edu== 4 ~ 0,
  TRUE ~ NA_integer_))

dtf2 <- dtf %>% filter(edu==5 | edu== 3 | edu==4) # at least upper sec

dtf2 <- dtf2 %>% mutate(fail_trans2 = case_when(
  edu == 4 | edu == 3 ~ 1,
  edu == 5  ~ 0,
  TRUE ~ NA_integer_))

generate_summary_table <- function(data, group_var) {
  summary_table <- data %>%
    group_by(across(all_of(group_var))) %>%
    summarise(
      N = n(),
      across(starts_with(c("ted", "upper", "compul", "p_ted", "low_isei")), 
             list(
               Mean = ~mean(., na.rm = TRUE), 
               SD = ~sd(., na.rm = TRUE), 
               Min = ~min(., na.rm = TRUE), 
               Max = ~max(., na.rm = TRUE)
             ))
    )
  
  return(summary_table)
}
summary_nuts1_b <- generate_summary_table(dtf, "nuts1")
summary_nuts1_trans1b <- generate_summary_table(dtf1, "nuts1")
summary_nuts1_trans2b <- generate_summary_table(dtf2, "nuts1")


## Now for those who have parents with TED 
dtf1_ted <- dtf1 %>% filter(p_ted==1)
dtf2_ted <- dtf2 %>% filter(p_ted==1)

# and those with no ted
dtf1_noted <- dtf1 %>% filter(p_ted==0)
dtf2_noted <- dtf2 %>% filter(p_ted==0)

# now their summaries:
summary_nuts1_trans1_ted <- generate_summary_table(dtf1_ted, "nuts1")
summary_nuts1_trans1_noted <- generate_summary_table(dtf1_noted, "nuts1")

summary_nuts1_trans2_ted <- generate_summary_table(dtf2_ted, "nuts1")
summary_nuts1_trans2_noted <- generate_summary_table(dtf2_noted, "nuts1")

# Save summary tables to an Excel file with two sheets
write_xlsx(list(Country = summary_country, 
                Nuts1= summary_nuts1,
                Country_trans1 = summary_country_trans1,
                Nuts1_trans1 = summary_nuts1_trans1,
                Country_trans2 = summary_country_trans2,
                Nuts1_trans2=  summary_nuts1_trans2,
                Nuts1_f=  summary_nuts1_b,
                Nuts1_trans1f=  summary_nuts1_trans1b,
                Nuts1_trans2f=  summary_nuts1_trans2b,
                Nuts1_trans1_ted= summary_nuts1_trans1_ted,
                Nuts1_trans1_noted= summary_nuts1_trans1_noted,
                Nuts1_trans2_ted= summary_nuts1_trans2_ted,
                Nuts1_trans2_noted= summary_nuts1_trans2_noted,
                Country_Trans1_ted= summary_country_trans1_ted,
                Country_Trans1_noted= summary_country_trans1_noted,
                Country_trans2_ted= summary_country_trans2_ted,
                Country_trans2_ted= summary_country_trans2_noted
                ), path = "summary_tables_new.xlsx")

