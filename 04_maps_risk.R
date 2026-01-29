setwd("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/figures")

map_risk1 <- merged_data %>% 
  filter(risk_trans1 != "NA") %>%
  ggplot() +
  geom_sf(aes(fill = risk_trans1, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option = "plasma",  direction = -1) +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(
    panel.background = element_rect(fill = "aliceblue"),
    plot.margin = unit(c(0.5, 0.5, 0.5, 0.5), "cm"),
    plot.title = element_text(hjust = 0.5, margin = margin(b = 10)),
    plot.caption = element_text(hjust = 0, margin = margin(t = 10)),
    legend.position = "bottom",
    legend.title = element_blank(),
    legend.key.width = unit(0.048, "npc"),
    legend.key.height = unit(0.3, "cm"),
    legend.text = element_text(size = 20),  # Adjust legend text size (change 12 to your desired size)
    legend.key.size = unit(1.5, "lines")
  ) +
  guides(color = "none") +
  labs(
    title = "Risk of low ISEI in the transition to upper-secondary education"
  )

map_risk1

ggsave("d33_map_risk1.png", plot = ,map_risk1, width = 12, height = 12, dpi = 300)


map_risk2 <- merged_data %>% 
  filter(risk_trans2 != "NA") %>%
  ggplot() +
  geom_sf(aes(fill = risk_trans2, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option = "plasma",  direction = -1) +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(
    panel.background = element_rect(fill = "aliceblue"),
    plot.margin = unit(c(0.5, 0.5, 0.5, 0.5), "cm"),
    plot.title = element_text(hjust = 0.5, margin = margin(b = 10)),
    plot.caption = element_text(hjust = 0, margin = margin(t = 10)),
    legend.position = "bottom",
    legend.title = element_blank(),
    legend.key.width = unit(0.048, "npc"),
    legend.key.height = unit(0.3, "cm"),
    legend.text = element_text(size = 20),  # Adjust legend text size (change 12 to your desired size)
    legend.key.size = unit(1.5, "lines")
  ) +
  guides(color = "none") +
  labs(
    title = "Risk of low ISEI in the transition to tertiary education"
  )

map_risk2

ggsave("d33_map_risk2.png", plot = ,map_risk2, width = 12, height = 12, dpi = 300)


map_risk1_ted <- merged_data %>% 
  filter(risk_trans1_ted != "NA") %>%
  ggplot() +
  geom_sf(aes(fill = risk_trans1_ted, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option = "plasma", direction=-1) +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(
    panel.background = element_rect(fill = "aliceblue"),
    plot.margin = unit(c(0.5, 0.5, 0.5, 0.5), "cm"),
    plot.title = element_text(hjust = 0.5, margin = margin(b = 10)),
    plot.caption = element_text(hjust = 0, margin = margin(t = 10)),
    legend.position = "bottom",
    legend.title = element_blank(),
    legend.key.width = unit(0.048, "npc"),
    legend.key.height = unit(0.3, "cm"),
    legend.text = element_text(size = 20),  # Adjust legend text size (change 12 to your desired size)
    legend.key.size = unit(1.5, "lines")
  ) +
  guides(color = "none") +
  labs(
    title = "Risk of low ISEI in the transition to upper-secondary education \n
    among those with TED parents"
  )

map_risk1_ted

ggsave("d33_map_risk1_ted.png", plot = map_risk1_ted, width = 12, height = 12, dpi = 300)

### ------- > selectivity in tertiary education

map_risk1_noted <- merged_data %>% 
  filter(risk_trans1_noted != "NA") %>%
  ggplot() +
  geom_sf(aes(fill = risk_trans1_ted, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option = "plasma", direction=-1) +
  scale_color_manual(values = c("#666666", "#666666", "#666666", "#666666"), guide = "none") +
  theme_light() + coord_sf(xlim = c(-23, 30), ylim = c(35, 70)) +
  theme(
    panel.background = element_rect(fill = "aliceblue"),
    plot.margin = unit(c(0.5, 0.5, 0.5, 0.5), "cm"),
    plot.title = element_text(hjust = 0.5, margin = margin(b = 10)),
    plot.caption = element_text(hjust = 0, margin = margin(t = 10)),
    legend.position = "bottom",
    legend.title = element_blank(),
    legend.key.width = unit(0.048, "npc"),
    legend.key.height = unit(0.3, "cm"),
    legend.text = element_text(size = 20),  # Adjust legend text size (change 12 to your desired size)
    legend.key.size = unit(1.5, "lines")
  ) +
  guides(color = "none") +
  labs(
    title = "Risk of low ISEI in the transition to upper-secondary education \n
    among those without TED parents"
  )

map_risk1_noted

ggsave("d33_map_risk1_noted.png", plot = map_risk1_noted, width = 12, height = 12, dpi = 300)
