
####   MAR MAPS DELIVERABLE D3.3

### FIRST SET OF MAPS: Trends of reproduction between and within countries 


# Install needed packages  ----
if (!require(sf)){ install.packages('sf') }
if (!require(haven)){ install.packages('haven') }
if (!require(eurostat)){ install.packages('eurostat') }
if (!require(rnaturalearth)){ install.packages('rnaturalearth') }
if (!require(rnaturalearthhires)){ install.packages('rnaturalearthhires') }
if (!require(wk)){ install.packages('wk') }
if (!require(tidyverse)){ install.packages('tidyverse') }
if (!require(vtable)){ install.packages('vtable') }
if (!require(corrplot)){ install.packages('corrplot') }
if (!require(Hmisc)){ install.packages('Hmisc') }
if (!require(patchwork)){ install.packages('patchwork') }
if (!require(stargazer)){ install.packages('stargazer') }
if (!require(sjPlot)){ install.packages('sjPlot') }
install.packages("devtools")
devtools::install_github("ropensci/rnaturalearthhires")  #usa il pacchetto per installare (come force)

# Library ----
library(tidyverse)
library(patchwork)
library(sf)
library(eurostat)
library(rnaturalearth)
library(corrplot)
library(haven)
library(sf)

# Import data ----

maps_country <- read_dta("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/data/maps_country.dta")
maps_nuts1 <- read_dta("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/data/maps_nuts1.dta")

# Download maps form eurostat (nuts_level = "all" downloads all the nuts, otherways es: nuts_level = "2")
geo_country<- eurostat::get_eurostat_geospatial(
  resolution = "01",
  nuts_level = "0",
  year = 2016, 
  make_valid = T)

# Rename the variables so the datasets can be merged
maps_country <- maps_country %>%
  rename(id = ccode)

# Merge maps 1 with eurostat and keep only useful countries 
ggmap_country <- geo_country %>% 
  left_join ( maps_country, by = "id" )  

#merged_data2 <- merged_data %>%
#  filter( NUTS == 0 | NUTS_ID == "FRM") %>% # this is to leave countries' external borders in the map
#  filter(!(NUTS_ID %in% c("AT", "BE", "BG", "CH", "CZ", "DE", "DK", 
#                          "EE", "ES", "FI", "FR", "UK", "EL", "HU", "IE", 
#                          "IS", "IT", "LT", "NL", "NO", "PL", "PT", "SE", "SI", "SK") & LEVL_CODE == 0)) 


#add boundaries for countries not in eurostat dataset
world <- ne_countries(scale = "large", returnclass = "sf") %>%
  select(postal, geometry, admin) %>% 
  filter (postal %in% c("UA","RUS", "BY", "BiH", "MD", "KO" ))  %>%
  select (id = postal , geometry)


ggmap_country <- bind_rows(ggmap_country, world) %>% 
  mutate(LEVL_CODE = ifelse(is.na(LEVL_CODE), 0, LEVL_CODE), 
         id = ifelse(is.na(id), ccode, id)) 


### ------------  now NUTS1
# Download maps form eurostat (nuts_level = "all" downloads all the nuts, otherways es: nuts_level = "2")
geo_nuts1<- eurostat::get_eurostat_geospatial(
  resolution = "01",
  nuts_level = "1",
  year = 2016, 
  make_valid = T)

# Rename the variables so the datasets can be merged
maps_nuts1 <- maps_nuts1 %>%
  rename(id = nuts1)

# Merge maps 1 with eurostat and keep only useful countries 
ggmap_nuts1 <- geo_nuts1 %>% 
  left_join ( maps_nuts1, by = "id" )  

#merged_data2 <- merged_data %>%
#  filter( NUTS == 0 | NUTS_ID == "FRM") %>% # this is to leave countries' external borders in the map
#  filter(!(NUTS_ID %in% c("AT", "BE", "BG", "CH", "CZ", "DE", "DK", 
#                          "EE", "ES", "FI", "FR", "UK", "EL", "HU", "IE", 
#                          "IS", "IT", "LT", "NL", "NO", "PL", "PT", "SE", "SI", "SK") & LEVL_CODE == 0)) 


#add boundaries for countries not in eurostat dataset
world <- ne_countries(scale = "large", returnclass = "sf") %>%
  select(postal, geometry, admin) %>% 
  filter (postal %in% c("UA","RUS", "BY", "BiH", "MD", "KO" ))  %>%
  select (id = postal , geometry)


ggmap_nuts1 <- bind_rows(ggmap_nuts1, world) %>% 
  mutate(LEVL_CODE = ifelse(is.na(LEVL_CODE), 0, LEVL_CODE), 
         id = ifelse(is.na(id), ccode, id)) 


