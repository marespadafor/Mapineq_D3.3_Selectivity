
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
setwd("~/Library/CloudStorage/OneDrive-UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/data")
maps <- read_dta("data_maps1_string.dta")

# Download maps form eurostat (nuts_level = "all" downloads all the nuts, otherways es: nuts_level = "2")
map_subn_units <- eurostat::get_eurostat_geospatial(
  resolution = "01",
  nuts_level = "all",
  year = 2016, 
  make_valid = T)


# Rename the variables so the datasets can be merged
maps1 <- maps1 %>%
  rename(NUTS_ID = region)

# Merge maps 1 with eurostat and keep only useful countries 
merged_data <- map_subn_units %>% 
  left_join ( maps1, by = "NUTS_ID" )  

merged_data <- merged_data %>%
  filter(!is.na(perc_ted) | (is.na(perc_ted) & LEVL_CODE == 0) | NUTS_ID == "FRM") %>% # this is to leave countries' external borders in the map
  filter(!(NUTS_ID %in% c("AT", "BE", "BG", "CH", "CZ", "DE", "DK", 
                          "EE", "ES", "FI", "FR", "UK", "EL", "HU", "IE", 
                          "IS", "IT", "LT", "NL", "NO", "PL", "PT", "SE", "SI", "SK") & LEVL_CODE == 0)) 


#add boundaries for countries not in eurostat dataset
world <- ne_countries(scale = "large", returnclass = "sf") %>%
  select(postal, geometry, admin) %>% 
  filter (postal %in% c("UA","RUS", "BY", "BiH", "MD", "KO" ))  %>%
  select (NUTS_ID = postal , geometry)


merged_data <- bind_rows(merged_data, world) %>% 
  mutate(LEVL_CODE = ifelse(is.na(LEVL_CODE), 0, LEVL_CODE), 
         id = ifelse(is.na(id), NUTS_ID, id)) 

# append (aggiungo rows) e se LEVL_CODE è missing sostituiscilo con zero, altrimenti lascia com'era 
# se id è vuoto, copia NUTS_ID (queste variabili ci servono per fare le mappe: id, LEVL_CODE)

#####   GRAFICO 1: Percentage of individuals with TERTIARY EDUCATION whose parents have TERTIARY EDUCATION  

g1 <- merged_data %>%
  ggplot() +
  geom_sf(aes(fill = perc_ted, color = "grey60"), size = 0.4) +
  scale_fill_gradient(low = "blue", high = "#FAE000", na.value = "white", limits = c(min(4), max(88))) +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(panel.background = element_rect(fill = "aliceblue"),
        plot.margin = unit(c(0.5, 0.5, 0.5, 0.5), "cm"),
        plot.title = element_text(hjust = 0.5, margin = margin(b = 10)), 
        plot.caption = element_text(hjust = 0, margin = margin(t = 10)), 
        legend.position = "bottom",
        legend.title=element_blank(),
        legend.key.width = unit(0.048, "npc"),   
        legend.key.height = unit(0.3, "cm"), 
        legend.text = element_text(size = 20),  # Adjust legend text size (change 12 to your desired size)
        legend.key.size = unit(1.5, "lines") 
  ) + 
  guides(color = "none") +  
  labs(
    title = "PANEL A: \nPercentage of individuals with TED whose parents attained TED"
  ) 


#####   GRAFICO 2: Percentage of individuals with TERTIARY EDUCATION whose parents DON'T have TERTIARY EDUCATION  

g2 <- merged_data %>%
  ggplot() +
  geom_sf(aes(fill = perc_noted, color = "grey60"), size = 0.4) +
  scale_fill_gradient(low = "blue", high = "#FAE000", na.value = "white", limits = c(min(4), max(88))) +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(panel.background = element_rect(fill = "aliceblue"),
        plot.margin = unit(c(0.5, 0.5, 0.5, 0.5), "cm"),
        plot.title = element_text(hjust = 0.5, margin = margin(b = 10)), 
        plot.caption = element_text(hjust = 0, margin = margin(t = 10)), 
        legend.position = "bottom",
        legend.title=element_blank(),
        legend.key.width = unit(0.048, "npc"),   
        legend.key.height = unit(0.3, "cm"),
        legend.text = element_text(size = 20),  # Adjust legend text size
        legend.key.size = unit(1.5, "lines") 
  ) + 
  guides(color = "none") +  
  labs(
    title = "PANEL B: \nPercentage of individuals with TED whose parents did not attain TED"
  ) 


# PUTTING ALL TOGETHER 
library(patchwork)

mappa1 <- g1 + g2 

mappa1 + plot_annotation(
  title = "Within-country reproduction of educational inequality", 
  caption = "", 
  theme = theme(plot.title = element_text(size = 22, hjust = 0.5, margin = margin(b = 50)))
) & 
  theme(title = element_text(size = 22)
  )


## SAVING THE GRAPHS 

ggsave(filename = paste0("/Users/ilari/Library/CloudStorage/OneDrive-UNED/ENCUESTA SOCIAL EUROPEA/mappa1.png"),
       width = 1920/72, height = 1080/72, dpi = 72)


## MAP 3: 

g3 <- merged_data %>%
  ggplot() +
  geom_sf(aes(fill = diff_perc, color = "grey60"), size = 0.4) +
  scale_fill_gradient(low = "blue", high = "#FAE000", na.value = "white", limits = c(min(merged_data$diff_perc), max(merged_data$diff_perc))) +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(panel.background = element_rect(fill = "aliceblue"),
        plot.margin = unit(c(0.5, 0.5, 0.5, 0.5), "cm"),
        plot.title = element_text(hjust = 0.5, margin = margin(b = 10)), 
        plot.caption = element_text(hjust = 0, margin = margin(t = 10)), 
        legend.position = "bottom",
        legend.title=element_blank(),
        legend.key.width = unit(0.048, "npc"),   
        legend.key.height = unit(0.3, "cm"),
        legend.text = element_text(size = 20),  # Adjust legend text size (change 12 to your desired size)
        legend.key.size = unit(1.5, "lines") 
  ) + 
  guides(color = "none") +  
  labs(
    title = "Differences in percentages") 

mappa2 <- g3 

mappa2 + plot_annotation(
  title = "Difference in percentage", 
  caption = "", 
  theme = theme(plot.title = element_text(size = 22, hjust = 0.5, margin = margin(b = 50)))
) & 
  theme(title = element_text(size = 18))



ggsave(filename = paste0("/Users/ilari/Library/CloudStorage/OneDrive-UNED/ENCUESTA SOCIAL EUROPEA/mappa2.png"),
       width = 1920/72, height = 1080/72, dpi = 72)