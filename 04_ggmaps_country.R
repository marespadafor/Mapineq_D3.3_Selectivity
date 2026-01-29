setwd("~/OneDrive - UNED/ENCUESTA SOCIAL EUROPEA/Deliverable_3.3/figures/country_level")

map_sel_out1 <- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill = sel_out1, color = "grey60"), size = 0.4) +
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

map_sel_out1

ggsave("d33_map_sel_out1.png", plot = map_sel_out1, width = 12, height = 12, dpi = 300)


### ------- > selectivity in tertiary education

map_sel_out2 <- ggmap_country %>% 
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

map_sel_out2

ggsave("d33_map_sel_out2.png", plot = map_sel_out2, width = 12, height = 12, dpi = 300)


### ---> now selectivity transition

map_sel_trans1<- ggmap_country %>% 
  ggplot() +
  geom_sf(aes(fill = sel_trans1, color = "grey60"), size = 0.4) +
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

map_sel_trans1

ggsave("d33_map_sel_trans1.png", plot = map_sel_trans1, width = 12, height = 12, dpi = 300)


### ------- > selectivity in tertiary education

map_sel_trans2 <- ggmap_country %>%   ggplot() +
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

map_sel_trans2

ggsave("d33_map_sel_trans2.png", plot = map_sel_trans2, width = 12, height = 12, dpi = 300)


### -------------------------------------------------- now we do the risks:


map_isei_risk1 <- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =iseilow_trans1 , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction = -1) +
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

map_isei_risk1

ggsave("d33_map_isei_risk1.png", plot = map_isei_risk1, width = 12, height = 12, dpi = 300)



map_isei_risk1_noted <- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =iseilow_trans1_noted , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction = -1) +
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

map_isei_risk1_noted

ggsave("d33_map_isei_risk1_noted.png", plot = map_isei_risk1_noted, width = 12, height = 12, dpi = 300)


### now ted
map_isei_risk1_ted <- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =iseilow_trans1_ted , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction=-1) +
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

map_isei_risk1_ted

ggsave("d33_map_isei_risk1_ted.png", plot = map_isei_risk1_ted, width = 12, height = 12, dpi = 300)

### NOW INEQUALITIES

map_isei_ineq_trans1 <- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =ineq_isei_trans1 , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction = -1) +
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

map_isei_ineq_trans1

ggsave("d33_map_isei_ineq_trans1.png", plot = map_isei_ineq_trans1, width = 12, height = 12, dpi = 300)



### -------------------------------------------------- now we do the risks transition 2 !!
map_isei_risk2 <- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =iseilow_trans2 , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction=-1) +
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

map_isei_risk2
ggsave("d33_map_isei_risk2.png", plot = map_isei_risk2, width = 12, height = 12, dpi = 300)

map_isei_risk2_noted <- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =iseilow_trans2_noted , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction=-1) +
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

map_isei_risk2_noted

ggsave("d33_map_isei_risk2_noted.png", plot = map_isei_risk2_noted, width = 12, height = 12, dpi = 300)


### now ted
map_isei_risk2_ted <- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =iseilow_trans2_ted , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction=-1) +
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

map_isei_risk2_ted

ggsave("d33_map_isei_risk2_ted.png", plot = map_isei_risk2_ted, width = 12, height = 12, dpi = 300)

map_isei_ineq_trans2 <- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =ineq_isei_trans2, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction = -1) +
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

map_isei_ineq_trans2

summary(ggmap_country$ineq_isei_trans2)

ggsave("d33_map_isei_ineq_trans2.png", plot = map_isei_ineq_trans2, width = 12, height = 12, dpi = 300)

# -------------------------------------------------- now we do outcome TERTIARY
map_iseilow_ted <- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =iseilow_ted , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction=-1) +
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
map_iseilow_trans2
map_iseilow_ted

ggsave("d33_map_iseilow_ted.png", plot = map_iseilow_ted, width = 12, height = 12, dpi = 300)

map_iseilow_ted_ted <- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =iseilow_ted_ted , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction=-1,limits=c(0,15)) +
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

map_iseilow_ted_ted

ggsave("d33_map_iseilow_ted_ted.png", plot = map_iseilow_ted_ted, width = 12, height = 12, dpi = 300)


### now no ted
map_iseilow_ted_noted <- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =iseilow_ted_noted , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction=-1, limits=c(0,15)) +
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

map_iseilow_ted_noted

ggsave("d33_map_iseilow_ted_noted.png", plot = map_iseilow_ted_noted, width = 12, height = 12, dpi = 300)

map_ineq_isei_ted <- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =ineq_isei_ted, color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction = -1) +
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

ggsave("d33_map_ineq_isei_ted.png", plot = map_ineq_isei_ted, width = 12, height = 12, dpi = 300)
map_ineq_isei_ted

map_iseilow_ted<- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =iseilow_ted , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction=-1, limits=c(0,55)) +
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
  guides(color = "none") + 
  ggtitle("Risk of low ISEI among \nthose with tertiary education")

map_iseilow_ted

map_iseilow_trans2<- ggmap_country %>%   ggplot() +
  geom_sf(aes(fill =iseilow_trans2 , color = "grey60"), size = 0.4) +
  scale_fill_viridis_c(na.value = "white", option="plasma", direction=-1, limits=c(0,55)) +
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
  guides(color = "none") + 
  ggtitle("Risk of low ISEI among \nthose with upper secondary education")

map_iseilow_trans2


together <- map_iseilow_ted + map_iseilow_trans2
together
ggsave("d33_map_iseilow_ted_trans2.png", plot = together, width = 12, height = 6, dpi = 300)

