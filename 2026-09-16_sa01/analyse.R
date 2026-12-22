# SA-01 — Daten visualisieren (Hausaufgabe UE 1)
library(tidyverse)
library(palmerpenguins)

# 1. Setup + erstes Ritual
glimpse(penguins)

# 2. Grammatik übertragen
p2 <- ggplot(penguins,
       aes(x = flipper_length_mm, y = body_mass_g, color = species)) +
  geom_point() +
  labs(x = "Flossengröße (mm)", y = "Körpermasse (g)")
ggsave("plot2_flosse_masse.png", p2, width = 7, height = 4.5, dpi = 120)

penguins |>
  group_by(species) |>
  summarise(masse_mittel = mean(body_mass_g, na.rm = TRUE),
            r_flosse_masse = cor(flipper_length_mm, body_mass_g, use = "complete.obs"))

# 3a. feste Einstellung vs. Mapping
p3a1 <- ggplot(penguins, aes(x = species, y = body_mass_g)) + geom_point(color = "red")
p3a2 <- ggplot(penguins, aes(x = species, y = body_mass_g, color = species)) + geom_point()
ggsave("plot3a_fest.png", p3a1, width = 6, height = 4, dpi = 120)
ggsave("plot3a_mapping.png", p3a2, width = 6, height = 4, dpi = 120)

# 3b. "+" am Zeilenanfang -> Fehler (absichtlich auskommentiert)
# ggplot(penguins, aes(x = body_mass_g))
#   + geom_histogram(binwidth = 250)
# Fehler in +geom_histogram(binwidth = 250): ungültiges Argument für unären Operator

# 4. Eigene Frage: Hängen Schnabellänge und Schnabeltiefe zusammen?
p4 <- ggplot(penguins, aes(x = bill_length_mm, y = bill_depth_mm)) +
  geom_point(aes(color = species)) +
  geom_smooth(method = "lm", color = "black") +                  # alle zusammen
  geom_smooth(aes(color = species), method = "lm", se = FALSE) + # je Art
  labs(x = "Schnabellänge (mm)", y = "Schnabeltiefe (mm)",
       color = "Art",
       title = "Schnabellänge vs. Schnabeltiefe")
ggsave("plot4_schnabel.png", p4, width = 7, height = 4.5, dpi = 120)

cor(penguins$bill_length_mm, penguins$bill_depth_mm, use = "complete.obs")
penguins |>
  group_by(species) |>
  summarise(r = cor(bill_length_mm, bill_depth_mm, use = "complete.obs"))
