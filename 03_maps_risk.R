setwd("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/figures")

ggmap_country$upper2<- ggmap_country$upper*100
ggmap_country$ted2 <- ggmap_country$ted*100

# MAP 1: % People with upper secondary education over the total
map_out1 <- ggmap_country %>% 
  ggplot() +
  geom_sf(aes(fill = upper, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option = "plasma") +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(
    panel.background = element_rect(fill = "aliceblue"),
    #plot.margin = unit(c(0, 0, 2, 1), "cm"),  # Add space at the bottom and to the right for the legend and caption
    plot.title = element_text(hjust = 0.5, margin = margin(b = 10)),
    plot.caption = element_text(hjust = 0, margin = margin(t = 10)),
    legend.position = "bottom",  # Position the legend at the bottom
    legend.title = element_blank(),
    legend.key.width = unit(0.048, "npc"),
    legend.key.height = unit(0.5, "cm"),  # Adjust the height of the legend key
    legend.text = element_text(size = 12),  # Adjust legend text size (change 12 to your desired size)
    legend.key.size = unit(2, "lines")  # Adjust the size of the legend key
  ) + guides(color = "none") +
  ggtitle(" % individuals with upper secondary education")

map_out1

ggsave("d33_map_out1.png", plot = map_out1, width = 12, height = 12, dpi = 300)


# MAP 2: % People with tertiary education over the total
map_out2 <- ggmap_country %>% 
  ggplot() +
  geom_sf(aes(fill = ted, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option = "plasma") +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(
    panel.background = element_rect(fill = "aliceblue"),
    #plot.margin = unit(c(0, 0, 2, 1), "cm"),  # Add space at the bottom and to the right for the legend and caption
    plot.title = element_text(hjust = 0.5, margin = margin(b = 10)),
    plot.caption = element_text(hjust = 0, margin = margin(t = 10)),
    legend.position = "bottom",  # Position the legend at the bottom
    legend.title = element_blank(),
    legend.key.width = unit(0.048, "npc"),
    legend.key.height = unit(0.5, "cm"),  # Adjust the height of the legend key
    legend.text = element_text(size = 12),  # Adjust legend text size (change 12 to your desired size)
    legend.key.size = unit(2, "lines")  # Adjust the size of the legend key
  ) +
  guides(color = "none")# +
 # ggtitle("% of individuals with tertiary education")

map_out2

ggsave("d33_map_out2.png", plot = map_out2, width = 12, height = 12, dpi = 300)

# MAP 3: % of people who make the transition to secondary education

map_sel1 <- ggmap_country %>% 
  ggplot() +
  geom_sf(aes(fill = , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option = "plasma") +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(
    panel.background = element_rect(fill = "aliceblue"),
    #plot.margin = unit(c(0, 0, 2, 1), "cm"),  # Add space at the bottom and to the right for the legend and caption
    plot.title = element_text(hjust = 0.5, margin = margin(b = 10)),
    plot.caption = element_text(hjust = 0, margin = margin(t = 10)),
    legend.position = "bottom",  # Position the legend at the bottom
    legend.title = element_blank(),
    legend.key.width = unit(0.048, "npc"),
    legend.key.height = unit(0.5, "cm"),  # Adjust the height of the legend key
    legend.text = element_text(size = 12),  # Adjust legend text size (change 12 to your desired size)
    legend.key.size = unit(2, "lines")  # Adjust the size of the legend key
  ) +
  guides(color = "none") 

map_sel1

ggsave("d33_map_sel1.png", plot = map_sel1, width = 12, height = 12, dpi = 300)

# MAP 4: % of people who make the transition to secondary education

#ggmap_country$sel_ted2 <- ggmap_country$sel_ted*100
ggmap_country$sel_ted

map_sel2 <- ggmap_country %>% 
  ggplot() +
  geom_sf(aes(fill = sel_ted, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option = "plasma") +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(
    panel.background = element_rect(fill = "aliceblue"),
    #plot.margin = unit(c(0, 0, 2, 1), "cm"),  # Add space at the bottom and to the right for the legend and caption
    plot.title = element_text(hjust = 0.5, margin = margin(b = 10)),
    plot.caption = element_text(hjust = 0, margin = margin(t = 10)),
    legend.position = "bottom",  # Position the legend at the bottom
    legend.title = element_blank(),
    legend.key.width = unit(0.048, "npc"),
    legend.key.height = unit(0.5, "cm"),  # Adjust the height of the legend key
    legend.text = element_text(size = 12),  # Adjust legend text size (change 12 to your desired size)
    legend.key.size = unit(2, "lines")  # Adjust the size of the legend key
  ) +
  guides(color = "none") 

map_sel2


ggsave("d33_map_sel2.png", plot = map_sel2, width = 12, height = 12, dpi = 300)


# MAP 4: % of people who do not make the tertiary education transition risk low isei
ggmap_country$ine
ggmap_country$risk_low_isei_fail_trans2_ted

map_risk_ted <- ggmap_country %>% 
  ggplot() +
  geom_sf(aes(fill = risk_low_isei_fail_trans2_ted, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option = "plasma", limits=c(0,55)) +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(
    panel.background = element_rect(fill = "aliceblue"),
    #plot.margin = unit(c(0, 0, 2, 1), "cm"),  # Add space at the bottom and to the right for the legend and caption
    plot.title = element_text(hjust = 0.5, margin = margin(b = 10)),
    plot.caption = element_text(hjust = 0, margin = margin(t = 10)),
    legend.position = "bottom",  # Position the legend at the bottom
    legend.title = element_blank(),
    legend.key.width = unit(0.048, "npc"),
    legend.key.height = unit(0.5, "cm"),  # Adjust the height of the legend key
    legend.text = element_text(size = 12),  # Adjust legend text size (change 12 to your desired size)
   # legend.key.size = unit(2, "lines")  # Adjust the size of the legend key
  ) +
  guides(color = "none") +
  ggtitle("Pabel A: % of low ISEI among those who  \n  fail the transition with TED parents")

ggsave("d33_map_risk_ted.png", plot = map_risk_ted, width = 12, height = 12, dpi = 300)

map_risk_ted

map_risk_noted <- ggmap_country %>% 
  ggplot() +
  geom_sf(aes(fill = risk_low_isei_fail_trans2_noted, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option = "plasma", limits=c(0,55)) +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(
    panel.background = element_rect(fill = "aliceblue"),
    #plot.margin = unit(c(0, 0, 2, 1), "cm"),  # Add space at the bottom and to the right for the legend and caption
    plot.title = element_text(hjust = 0.5, margin = margin(b = 10)),
    plot.caption = element_text(hjust = 0, margin = margin(t = 10)),
    legend.position = "bottom",  # Position the legend at the bottom
    legend.title = element_blank(),
    legend.key.width = unit(0.048, "npc"),
    legend.key.height = unit(0.5, "cm"),  # Adjust the height of the legend key
    legend.text = element_text(size = 12),  # Adjust legend text size (change 12 to your desired size)
   # legend.key.size = unit(2, "lines")  # Adjust the size of the legend key
  ) +
  guides(color = "none") +
  ggtitle("Panel B: % of low ISEI among those who \n fail the transition without TED parents")

map_risk_noted


ggsave("d33_map_risk_noted.png", plot = map_risk_ted, width = 12, height = 12, dpi = 300)

map_risk <-  map_risk_ted + map_risk_noted
map_risk

ggsave("d33_map_risk_all.png", plot = map_risk, width = 12, height = 12, dpi = 300)

ggmap_country$inequality_downward
map_ineq_risk <- ggmap_country %>% 
  ggplot() +
  geom_sf(aes(fill = inequality_downward, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option = "plasma") +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(
    panel.background = element_rect(fill = "aliceblue"),
    #plot.margin = unit(c(0, 0, 2, 1), "cm"),  # Add space at the bottom and to the right for the legend and caption
    plot.title = element_text(hjust = 0.5, margin = margin(b = 10)),
    plot.caption = element_text(hjust = 0, margin = margin(t = 10)),
    legend.position = "bottom",  # Position the legend at the bottom
    legend.title = element_blank(),
    legend.key.width = unit(0.048, "npc"),
    legend.key.height = unit(0.5, "cm"),  # Adjust the height of the legend key
    legend.text = element_text(size = 12),  # Adjust legend text size (change 12 to your desired size)
    # legend.key.size = unit(2, "lines")  # Adjust the size of the legend key
  ) +
  guides(color = "none") #+
#ggtitle("Panel B: % of low ISEI among those who \n fail the transition without TED parents")

map_ineq_risk
ggsave("d33_map_risk_ineq.png", plot = map_ineq_risk, width = 12, height = 12, dpi = 300)


ggmap_country$risk_u3_fail2_ted

map_risku3_ted <- ggmap_country %>% 
  ggplot() +
  geom_sf(aes(fill = risk_u3_fail2_ted, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option = "plasma", limits=c(15,60)) +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(
    panel.background = element_rect(fill = "aliceblue"),
    #plot.margin = unit(c(0, 0, 2, 1), "cm"),  # Add space at the bottom and to the right for the legend and caption
    plot.title = element_text(hjust = 0.5, margin = margin(b = 10)),
    plot.caption = element_text(hjust = 0, margin = margin(t = 10)),
    legend.position = "bottom",  # Position the legend at the bottom
    legend.title = element_blank(),
    legend.key.width = unit(0.048, "npc"),
    legend.key.height = unit(0.5, "cm"),  # Adjust the height of the legend key
    legend.text = element_text(size = 12),  # Adjust legend text size (change 12 to your desired size)
    # legend.key.size = unit(2, "lines")  # Adjust the size of the legend key
  ) +
  guides(color = "none") +
  ggtitle("Pabel A: % of unemployment among those who  \n  fail the transition with TED parents")

ggsave("d33_map_risku3_ted.png", plot = map_risku3_ted, width = 12, height = 12, dpi = 300)

map_risku3_ted

map_risku3_noted <- ggmap_country %>% 
  ggplot() +
  geom_sf(aes(fill = risk_u3_fail2_noted, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option = "plasma", limits=c(15,60)) +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(
    panel.background = element_rect(fill = "aliceblue"),
    #plot.margin = unit(c(0, 0, 2, 1), "cm"),  # Add space at the bottom and to the right for the legend and caption
    plot.title = element_text(hjust = 0.5, margin = margin(b = 10)),
    plot.caption = element_text(hjust = 0, margin = margin(t = 10)),
    legend.position = "bottom",  # Position the legend at the bottom
    legend.title = element_blank(),
    legend.key.width = unit(0.048, "npc"),
    legend.key.height = unit(0.5, "cm"),  # Adjust the height of the legend key
    legend.text = element_text(size = 12),  # Adjust legend text size (change 12 to your desired size)
    # legend.key.size = unit(2, "lines")  # Adjust the size of the legend key
  ) +
  guides(color = "none") +
  ggtitle("Panel B: % of low ISEI among those who \n fail the transition without TED parents")

map_risk_noted


ggsave("d33_map_risku3_noted.png", plot = map_risku3_ted, width = 12, height = 12, dpi = 300)

map_risku3 <-  map_risku3_ted + map_risku3_noted
map_risku3

ggsave("d33_map_risku3_all.png", plot = map_risku3, width = 12, height = 12, dpi = 300)


# Install and load necessary libraries
install.packages("plm")
library(plm)

# Create a pdata.frame with the required columns
pdata_your_data <- pdata.frame(
  dta,
  index = c("country")
)

# Estimate the fixed effects logistic regression model
model <- plm(
  low_isei ~ p_ted * fail_trans2 + essround + agea,
  data = pdata_your_data,
  model = "within"
)

# Display the summary of the model
summary(model)
library(stargazer)

stargazer(model, type = "latex", header = FALSE)

