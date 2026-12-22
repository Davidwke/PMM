# HÜ 2026-10-21: Themen und Fragestellungen

Grundlage: `GRG-PMM/Projekte/fragestellungen-statistik/` (km9a.md, km7.md und die Themenfiles).

## Thema 1: Strompreise in Europa (Energie / Facility Management)

Quelle: km9a.md F7 bzw. km7.md F1/F3, Daten `daten/strompreise-eu-haushalte.csv` (Eurostat).

**Frage an die Daten:**
Zahlen österreichische Haushalte signifikant mehr für Strom als der Durchschnitt der europäischen
Länder, und hat sich der Preis zwischen 2025 und 2026 verändert?

- Methode: EDA (Boxplot je Halbjahr, wo liegt AT?), Konfidenzintervall bzw. t-Test für den
  Ländermittelwert gegen den AT-Preis, gepaarter t-Test 2025-S1 gegen 2026-S1 (dieselben Länder).

## Thema 2: Klimawandel in Österreich

Quelle: klima-klimawandel.md F-K1 bis F-K3, Daten `daten/tempanomalien-global.csv`.

**Frage an die Daten:**
Ist die globale Erwärmung seit 1880 nur Schwankung oder ein echter Trend, und wird der Anstieg
schneller (linear oder beschleunigt)? Steigt Österreich schneller als das globale Mittel?

- Methode: Trend-Regression `lm(anomalie_jahr ~ jahr)` gegen ein quadratisches Modell
  `lm(anomalie_jahr ~ jahr + I(jahr^2))`, Steigung vor/nach 1980 vergleichen.
  Für Österreich braucht es zusätzlich Stationsdaten (GeoSphere Austria, siehe F-K3).

## Thema 3: Schokoladenduft im Buchladen (echter Versuch / DoE)

Quelle: kuriose-quellen.md F-C11, Daten `daten/schokoladenduft-buchladen.csv`.

**Frage an die Daten:**
Steigt der Umsatz eines Buchladens mit Café, wenn es nach Schokolade riecht, und wenn ja,
bei Büchern, Kaffee oder Essen?

- Methode: Das ist ein randomisierter Versuch (14 Kontroll-, 16 Duft-Tage), kein
  Beobachtungsdatensatz. Damit darf man einen ursächlichen Effekt behaupten. Je Umsatzkategorie
  (`book`, `coffee`, `food`, `grandtotal`) ein t-Test „Duft“ gegen „Kontrolle“, dabei auf das
  Problem des mehrfachen Testens achten.
