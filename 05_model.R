# Install and load necessary libraries
library(plm)

dtf <- dta %>% filter(edu>=3)
table(dtf$upper)
table(dtf$edu)


# Estimate the fixed effects logistic regression model
model1 <- lm(
  low_isei ~ p_ted + upper  + agea + 
    gender + migrant_origin + factor(essround) + factor(country),
  data = dtf)
model2 <- lm(
  low_isei ~ p_ted * upper  + agea + 
    gender + migrant_origin + factor(essround) + factor(country),
   data = dtf)

# Display the summary of the model
summary(model)
library(stargazer)

stargazer(model1, model2, type = "text", header = FALSE)

stargazer(model1, model2, type = "latex", header = FALSE)

