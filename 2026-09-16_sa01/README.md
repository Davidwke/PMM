# Aufgabe SA-01: Daten visualisieren

Name: David Wanke &nbsp;&nbsp;&nbsp; Abgabe: 2026-12-22

Skript: [analyse.R](analyse.R) (erzeugt alle Plots in diesem Ordner)

---

## 1. Setup + erstes Ritual

```r
library(tidyverse)
library(palmerpenguins)
glimpse(penguins)
```

- Zeilen (Pinguine): **344**, Spalten: **8**
- Typ von `species`: **`fct` (Faktor)**; `body_mass_g`: **`int` (ganze Zahl)**
- `install.packages("tidyverse")` lädt das Paket aus dem Internet (CRAN) und installiert es
  auf dem Rechner. Das braucht man **einmal** pro Rechner bzw. R-Version.
  `library(tidyverse)` lädt das bereits installierte Paket in die aktuelle R-Sitzung. Das braucht
  man **in jeder neuen Sitzung bzw. jedem Skript**. Bei `install.packages()` steht der Name in
  Anführungszeichen, bei `library()` geht es auch ohne.

---

## 2. Die Grammatik übertragen

![Flossengröße vs. Körpermasse](plot2_flosse_masse.png)

- Steigt die Körpermasse mit der Flossengröße für **alle drei Arten**? **Ja.** Innerhalb jeder Art
  ist der Zusammenhang positiv (Korrelation Adelie r = 0,47, Chinstrap r = 0,64, Gentoo r = 0,70).
- Welche Art ist am schwersten? **Gentoo** (im Mittel ca. 5076 g, Adelie und Chinstrap ca. 3700 g).

---

## 3. Vorhersagen

**a)** Zeile 1: alle Punkte sind **rot**, weil die Farbe eine *feste Einstellung* ist (außerhalb
von `aes()`). Es gibt **keine Legende**.
Zeile 2: die Farbe ist ein *Mapping* (in `aes()`), d. h. jede Art bekommt automatisch eine
eigene Farbe, und ggplot erzeugt eine **Legende** `species`.

R-Ergebnis: stimmt mit der Vorhersage überein
([fest](plot3a_fest.png) / [Mapping](plot3a_mapping.png)). Die Lage der Punkte ist in beiden
Plots identisch, nur die Farbe und die Legende unterscheiden sich.

**b)** Vorhersage: R führt die erste Zeile als vollständigen Befehl aus (leeres Koordinatensystem
ohne Histogramm). Die zweite Zeile beginnt mit `+` und wird als eigener Befehl gelesen, also ein
„+“ mit nur einem Argument → Fehler.

R-Ergebnis: Es erscheint ein leerer Plot (nur x-Achse `body_mass_g`), danach:

```
Error in `+.gg`:
! Cannot use `+` with a single argument.
ℹ Did you accidentally put `+` on a new line?
```

---

## 4. Eine eigene Frage finden

![Schnabellänge vs. Schnabeltiefe](plot4_schnabel.png)

- **Meine Frage:** Haben Pinguine mit längerem Schnabel auch einen tieferen (höheren) Schnabel?
- **Was zeigt der Plot?** Über alle Pinguine gerechnet ist der Zusammenhang **negativ**
  (schwarze Linie, r = −0,24): längere Schnäbel wirken „flacher“. Färbt man aber nach Art, ist er
  **innerhalb jeder Art positiv** (r = 0,39 / 0,65 / 0,64). Der negative Gesamttrend entsteht nur,
  weil Gentoos lange, aber flache Schnäbel haben (Simpson-Paradox).
- **Welcher Geom passt?** Es geht um einen **Zusammenhang** zweier Zahlen-Spalten, also
  `geom_point()` (Streudiagramm) plus `geom_smooth()` für den Trend. Ein Histogramm
  (`geom_histogram`) zeigt nur die **Verteilung** einer einzelnen Variable, und ein
  Balkendiagramm (`geom_bar`) **zählt Kategorien**. Beide können keinen Zusammenhang zwischen
  zwei Zahlen-Variablen zeigen.

---

## 5. Kapitel-Check (Kap. 2: Workflow: basics)

- **Warum steht das `+` am Zeilenende?** R führt eine Zeile aus, sobald sie ein vollständiger
  Ausdruck ist. Steht das `+` am Ende, ist der Ausdruck unvollständig, und R liest in der nächsten
  Zeile weiter (Konsole zeigt `+` als Fortsetzungs-Prompt). Steht es am Anfang, ist die erste Zeile
  schon fertig und wird allein ausgeführt; die nächste Zeile ist ein unäres `+` und ggplot2 meldet
  „Cannot use `+` with a single argument. Did you accidentally put `+` on a new line?“.
- **Warum `<-` im Skript?** Mit `<-` wird ein Ergebnis unter einem Namen gespeichert und kann
  später wiederverwendet werden, ohne neu zu rechnen. Im Skript ist der ganze Weg dokumentiert und
  jederzeit reproduzierbar. Was man nur in der Konsole tippt, ist nach der Sitzung verloren.
