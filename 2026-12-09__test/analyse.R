# Praxistest 5AHWIT, 9.12.2026 — Aufgabe 1: Teiglinge in der Bäckerei
# Sollgewicht 80 g, Toleranz ± 1,5 g (in Ordnung: 78,5 g bis 81,5 g)
library(tidyverse)

# Einlesen: Trennzeichen ";" und Dezimalkomma -> read_csv2
teig <- read_csv2("daten/teiglinge.csv")
head(teig)   # Kontrolle: 79,3 / 79,3 / 79,9 / 79,8 wie in der Datei
summary(teig$gewicht_g)

# Spalte is_ok (round() gegen die Gleitkomma-Falle an der Toleranzgrenze)
teig <- teig |>
  mutate(is_ok = if_else(is.na(gewicht_g), NA,
                 if_else(round(abs(gewicht_g - 80), 10) > 1.5,
                         "ausserhalb", "in_Toleranz")))

sum(is.na(teig$is_ok))   # 8 Teiglinge ohne Gewicht

# Kreuztabelle Backlinie x is_ok und Chi-Quadrat-Test
tab <- table(teig$linie, teig$is_ok)
addmargins(tab)
chisq.test(tab)
