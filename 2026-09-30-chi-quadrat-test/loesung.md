# Lösung KM7-02: Der Chi-Quadrat-Test

Name: David Wanke &nbsp;&nbsp;&nbsp; Abgabe: 2026-12-22

RStudio-Projekt: [pmm-km7-02.Rproj](pmm-km7-02.Rproj), Skript: [analyse.R](analyse.R)
Daten: `betriebsdaten.csv` (120 Zeilen, 3 Maschinen × 10 Chargen × 4 Teile)

Die Zahlen unten folgen der Angabe (6 Ausschussteile bei M3). Zur Gleitkomma-Falle,
die diese Zahl verfälscht, siehe den [Zusatz](#zusatz-gleitkomma-falle) am Ende.

```
     ausserhalb in_Toleranz Sum
M1            0          37  37
M2            0          39  39
M3            6          34  40
Sum           6         110 116
```

---

## 1. Vorhersagen

**a)** Gültige Messungen: **116**. Nicht 120, weil **4 Messungen fehlen** (`masse_mm` ist `NA`);
`table()` lässt NA-Werte weg.

**b)** erwartet(M1, außen) = 37 · 6 / 116 = **1,914**

**c)** Erwartete Häufigkeiten: Spalte „außerhalb“ 1,91 / 2,02 / 2,07, Spalte „in Toleranz“
35,09 / 36,98 / 37,93. **3 von 6 Zellen** liegen unter 5, also sind nur 50 % ≥ 5.
Regel **nicht erfüllt** → **exakter Test nach Fisher** (`fisher.test()`).

---

## 2. Die Teststatistik von Hand

**a)**

| Zelle | beobachtet | erwartet | Beitrag |
|-------|-----------|----------|---------|
| M1 außerhalb | 0 | 1,914 | (0 − 1,914)² / 1,914 = **1,914** |
| M2 außerhalb | 0 | 2,017 | (0 − 2,017)² / 2,017 = **2,017** |
| M3 außerhalb | 6 | 2,069 | (6 − 2,069)² / 2,069 = **7,469** |

Spalte „in Toleranz“: 0,104 / 0,110 / 0,407.

**b)** R liefert dieselben Werte. Summe der Beiträge: **12,022**, `chisq.test(tab)$statistic`:
**12,022**. Die größte Abweichung bei der Handrechnung gibt es bei **M3 außerhalb**: Hier wird die
Differenz quadriert und durch einen kleinen Nenner (2,07) geteilt, deshalb wirkt sich das Runden
des Erwartungswerts (z. B. 2,07 statt 2,069) am stärksten aus (7,465 statt 7,469).

**c)** Den größten Beitrag liefert **M3 außerhalb** (7,47). Beides spielt mit: Es ist die Zelle mit
der größten relativen Abweichung (6 statt 2,07 erwartet, fast das Dreifache), **und** der Nenner ist
klein. Dieselbe absolute Abweichung (3,93) in der Zelle „M3 in Toleranz“ liefert nur 0,41, weil dort
durch 37,93 geteilt wird. Bei den Nullzellen M1/M2 ist der Beitrag einfach gleich dem Erwartungswert
(0 − e)²/e = e und deshalb klein.

---

## 3. Der Unabhängigkeitstest

- X²: **12,022**, df: **2**
- p-Wert (Chi): **0,0025** (0,002452), p-Wert (Fisher): **0,0032** (0,003177)
- Warum weichen sie ab? Der Chi-Test **nähert** die Verteilung der Teststatistik mit der
  χ²-Verteilung an (gilt nur bei ausreichend großen Erwartungswerten). Fisher rechnet die
  Wahrscheinlichkeit **exakt** über die hypergeometrische Verteilung aus.

**a)** df = (Zeilen − 1) · (Spalten − 1) = (**3** − 1) · (**2** − 1) = **2**

**b)** Warnung (deutsches R): `Chi-Quadrat-Approximation kann inkorrekt sein`
(englisch: `Chi-squared approximation may be incorrect`)

**c)** „Wenn Maschine und Ausschuss unabhängig wären, würde man eine so große oder noch größere
Abweichung von den erwarteten Häufigkeiten nur mit einer Wahrscheinlichkeit von 0,0025 (0,25 %)
beobachten.“ Da 0,0025 < 0,05 ist, wird **H0 verworfen**: Der Ausschussanteil hängt von der
Maschine ab.

---

## 4. Der Anpassungstest (Sollquote 10 % Ausschuss)

**a)**

| Maschine | beobachtet (in/aus) | erwartet (in/aus) | X² | p-Wert |
|----------|-----------|----------|--------|--------|
| M1 | 37 / 0 | 33,3 / 3,7 | 4,111 | 0,0426 |
| M2 | 39 / 0 | 35,1 / 3,9 | 4,333 | 0,0374 |
| M3 | 34 / 6 | 36,0 / 4,0 | 1,111 | 0,2918 |

(Hinweis: In der Angabe steht bei M1 „erwartet 37 / 3,7“ und bei M2 „39 / 3,9“. Richtig sind
90 % von n, also 33,3 bzw. 35,1.)

**b)** Statistisch auffällig (p < 0,05) sind **M1 und M2**, **nicht M3**. Die Richtung: M1 und M2
haben **weniger** Ausschuss als 10 % (0 beobachtet statt 3,7 bzw. 3,9 erwartet), sie sind also
*besser* als die Sollquote. M3 liegt mit 6 statt 4 zwar darüber, aber nicht signifikant. Die
Richtung zeigt der p-Wert nicht; man erkennt sie nur durch den Vergleich beobachtet gegen erwartet
(bzw. am Vorzeichen der Residuen `chisq.test(...)$residuals`).

**c)** Der Anpassungstest prüft nur, ob die beobachteten Häufigkeiten **zu einer vorgegebenen
Verteilung passen**, und zwar zweiseitig: Weniger Ausschuss ist genauso „signifikant“ wie mehr.
Er bewertet nur die Zählung in/außerhalb und sagt nichts über Lage, Streuung oder Stabilität des
Prozesses (Prozessfähigkeit). Ein nicht signifikantes Ergebnis beweist außerdem nicht, dass die
Quote eingehalten wird; es fehlt nur der Nachweis einer Abweichung.

**d)** Beantwortet: *Weicht der Ausschussanteil dieser einen Maschine von 10 % ab?*
Beantwortet **nicht**: *Ist M3 schlechter als M1 und M2?* (das ist der Unabhängigkeitstest),
*Liegt M3 über 10 %?* (das wäre ein einseitiger Test) und *Warum* hat M3 Ausschuss.

---

## 5. Voraussetzungen prüfen

**a)** Unter 5 liegen: **M1 außen 1,91, M2 außen 2,02, M3 außen 2,07**. Das sind **3 von 6 = 50 %**.

**b)** Die 80-%-Regel ist **nicht erfüllt** (nur 50 % ≥ 5). Der p-Wert 0,0025 ist deshalb nur eine
ungenaue Näherung und für sich allein nicht verlässlich. Der exakte Fisher-Test liefert
p = 0,0032, die Entscheidung (H0 verwerfen) bleibt also gleich.

**c)** Ohne `suppressWarnings()`:
`Warnmeldung: In chisq.test(c(37, 0), p = c(0.9, 0.1)) : Chi-Quadrat-Approximation kann inkorrekt sein`.
Grund: Die erwartete Zelle „außerhalb“ ist bei allen Maschinen < 5 (3,7 / 3,9 / 4,0). Damit liegt bei
jedem Test 1 von 2 Zellen unter 5 (50 %). **Alle p-Werte aus Aufgabe 4 sind nur Näherungen.**
Die exakte Alternative ist der Binomialtest (`binom.test`): M1 p = 0,048, M2 p = 0,030,
M3 p = 0,287. Die Aussagen bleiben gleich, M1 liegt aber nur knapp unter 0,05.

---

## 6. Kapitel-Check (Navarro Kap. 12)

**a)**

1. **Zähldaten / kategoriale Daten:** Jede Beobachtung fällt in genau eine Kategorie, gezählt werden
   absolute Häufigkeiten (keine Prozente). → **erfüllt** (jedes Teil ist entweder in Toleranz oder
   außerhalb; NA wurden ausgeschlossen).
2. **Unabhängigkeit der Beobachtungen:** Jedes Teil wird nur einmal gezählt, und die Teile
   beeinflussen sich nicht gegenseitig. → **im Wesentlichen erfüllt**, mit Vorbehalt: Je 4 Teile
   stammen aus derselben Charge (bei M3 fallen 2 Ausschussteile in Charge 106), Teile einer Charge
   könnten also zusammenhängen.
3. **Erwartete Häufigkeiten groß genug** (alle ≥ 5 bzw. 80-%-Regel). → **nicht erfüllt**
   (50 % < 5), deshalb Fisher-Test als Kontrolle.

**b)** Der **Unabhängigkeitstest** fragt, ob zwei kategoriale Merkmale zusammenhängen (hier: hängt
in/außerhalb Toleranz von der Maschine ab?). In R bekommt er eine **Kreuztabelle**:
`chisq.test(tab)`. Der **Anpassungstest** fragt, ob die Häufigkeiten **eines** Merkmals zu einer
vorgegebenen Verteilung passen (hier: 90 % / 10 %). In R bekommt er einen **Vektor** von
Häufigkeiten und die Sollwahrscheinlichkeiten **`p =`**: `chisq.test(c(34, 6), p = c(0.9, 0.1))`.

**c)** **Nein.** Der Unabhängigkeitstest (p = 0,0025) sagt nur, *dass* Ausschuss und Maschine
zusammenhängen, aber nicht welche Maschine abweicht und in welche Richtung; das sieht man erst in der
Tabelle bzw. an den Residuen. Der Anpassungstest für M3 allein ist mit p = 0,29 **nicht**
signifikant, und „schlecht“ ist eine Bewertung gegen eine Grenze, die der zweiseitige Test gar nicht
prüft. Auffällig im Anpassungstest sind M1 und M2, und zwar weil sie *besser* sind.

---

## Zusatz: Gleitkomma-Falle

Die Angabe zählt bei M3 **6** Ausschussteile. Zwei davon (Charge 106: 10,15 mm, Charge 108:
10,15 mm) liegen aber **genau auf der Toleranzgrenze** und sind damit in Toleranz. Weil `10.15 - 10`
im Computer `0.15000000000000036` ergibt, ist `abs(masse_mm - 10) > 0.15` fälschlich `TRUE`.
Korrigiert mit `round(abs(masse_mm - 10), 10) > 0.15` (wie in `2026-11-25__chisq_rproj/analyse.R`):

```
     ausserhalb in_Toleranz Sum
M1            0          37  37
M2            0          39  39
M3            4          36  40
Sum           4         112 116
```

| | Angabe (6) | korrigiert (4) |
|---|---|---|
| X² (df = 2) | 12,022 | 7,871 |
| p (Chi) | 0,0025 | 0,0195 |
| p (Fisher) | 0,0032 | 0,0335 |
| Anpassungstest M3 | X² = 1,11, p = 0,29 | X² = 0, p = 1 (genau 10 %) |

H0 wird auch mit den korrigierten Daten verworfen (p < 0,05), aber deutlich knapper. M3 hat dann
genau die Sollquote von 10 %.
