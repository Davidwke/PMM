# KM7-02 — Der Chi-Quadrat-Test (Hausaufgabe)
# RStudio-Projekt pmm-km7-02, Daten: Betriebsdaten (Sollmaß 10,00 mm ± 0,15 mm)
library(tidyverse)

roh <- read_csv("../2026-11-25__chisq_rproj/assets/betriebsdaten.csv")

# 0. Datensatz — Variante laut Angabe (ohne round)
daten <- roh |>
  mutate(iok = if_else(is.na(masse_mm), NA,
              if_else(abs(masse_mm - 10) > 0.15,
                      "ausserhalb", "in_Toleranz")))
tab <- table(daten$maschine, daten$iok)
addmargins(tab)

# 2. Teststatistik "von Hand"
erwartet <- outer(rowSums(tab), colSums(tab)) / sum(tab)
round(erwartet, 4)
beitraege <- (tab - erwartet)^2 / erwartet
round(beitraege, 4)
sum(beitraege)
chisq.test(tab)$statistic

# 3. Unabhängigkeitstest
chisq.test(tab)          # Warnung: Chi-Quadrat-Approximation kann inkorrekt sein
fisher.test(tab)

# 4. Anpassungstest gegen 10 % Ausschuss je Maschine
quoten <- daten |> filter(!is.na(masse_mm)) |>
  group_by(maschine) |>
  summarise(n = n(), aus = sum(iok == "ausserhalb"), .groups = "drop") |>
  mutate(in_toleranz = n - aus)
quoten

lapply(split(quoten, quoten$maschine), function(q) {
  suppressWarnings(chisq.test(c(q$in_toleranz, q$aus), p = c(0.9, 0.1)))
})

# 5c. ohne suppressWarnings -> Warnung sichtbar
chisq.test(c(37, 0), p = c(0.9, 0.1))

# 5c. exakte Alternative zum Anpassungstest: Binomialtest
lapply(split(quoten, quoten$maschine), function(q) binom.test(q$aus, q$n, p = 0.1))

# Zusatz: Gleitkomma-Falle -------------------------------------------------
# 10.15 - 10 ist im Computer 0.1500000000000004 > 0.15 -> Grenzwerte werden
# fälschlich als "ausserhalb" gezählt. Korrekt mit round():
roh |> filter(round(abs(masse_mm - 10), 10) == 0.15)

daten_korr <- roh |>
  mutate(iok = if_else(is.na(masse_mm), NA,
              if_else(round(abs(masse_mm - 10), 10) > 0.15,
                      "ausserhalb", "in_Toleranz")))
tab_korr <- table(daten_korr$maschine, daten_korr$iok)
addmargins(tab_korr)
chisq.test(tab_korr)
fisher.test(tab_korr)
