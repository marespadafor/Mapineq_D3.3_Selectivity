

dtf <- dta %>% left_join(dta_c, by="ccode")

write_dta(dtf, "dtf.dta")

model1 <- dtf %>%
  filter(edu>=3) %>%
  lm(low_isei ~ sel_out2 + agea + gender + migrant_origin + 
       essround + factor(country), data = .)

model2 <- dtf %>%
  filter(edu==3 | edu==4) %>%
  lm(low_isei ~ sel_out2 + agea + gender + migrant_origin + 
       essround + factor(country), data = .)

model3 <- dtf %>%
  filter(edu>=3) %>%
  lm(low_isei ~ sel_trans2 + agea + gender + migrant_origin + 
       essround + factor(country), data = .)

model4 <- dtf %>%
  filter(edu ==3 | edu == 4) %>%
  lm(low_isei ~ sel_trans2 + agea + gender + migrant_origin + 
       essround + factor(country), data = .)


# Create a list of models
mlist <- list(model1, model2, model3, model4)

# Generate stargazer table
stargazer_table <- stargazer(mlist, type="text")

stargazer_table
dtf$ineq