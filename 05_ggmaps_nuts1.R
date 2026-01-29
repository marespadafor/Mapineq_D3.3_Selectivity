setwd("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/figures/nuts1_level")

ggmap_nuts1$total_obs_nuts1

dtf <- ggmap_nuts1


map_nuts1_sel_out1 <- dtf %>% 
  ggplot() +
  geom_sf(aes(fill =sel_out1 , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white") +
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
    legend.text = element_text(size = 12),  # Adjust legend text size (change 12 to your desired size)
    legend.key.size = unit(1.5, "lines")
  ) +
  guides(color = "none")


map_nuts1_sel_out1

ggsave("d33_map_nuts1_sel_out1.png", plot = map_nuts1_sel_out1, width = 12, height = 12, dpi = 300)


### ------- > selectivity in tertiary education

map_nuts1_sel_out2 <- ggmap_nuts1 %>% 
  ggplot() +
  geom_sf(aes(fill = sel_out2, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white") +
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
    legend.text = element_text(size = 12),  # Adjust legend text size (change 12 to your desired size)
    legend.key.size = unit(1.5, "lines")
  ) +
  guides(color = "none") 

map_nuts1_sel_out2

ggsave("d33_map_nuts1_sel_out2.png", plot = map_nuts1_sel_out2, width = 12, height = 12, dpi = 300)


### ---> now selectivity transition

map_nuts1_sel_trans2<- ggmap_nuts1 %>% 
  ggplot() +
  geom_sf(aes(fill = sel_trans2, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white") +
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
    legend.text = element_text(size = 12),  # Adjust legend text size (change 12 to your desired size)
    legend.key.size = unit(1.5, "lines")
  ) +
  guides(color = "none") 

map_nuts1_sel_trans2

ggsave("d33_map_nuts1_sel_trans2.png", plot = map_nuts1_sel_trans2, width = 12, height = 12, dpi = 300)

