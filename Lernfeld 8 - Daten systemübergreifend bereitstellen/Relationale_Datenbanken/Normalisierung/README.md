# Normalisierung (1. bis 3. Normalform)

Lernfeld 8 · Relationale Datenbanken

Ziel: Aus unstrukturierten Listen ein Relationenmodell in der 3. Normalform entwickeln und jeden Schritt **begründen** können.

## Video zum Einstieg

[![Video: Normalisierung einer relationalen Datenbank – Normalformen 1 bis 3](https://img.youtube.com/vi/wznoISlyMf0/hqdefault.jpg)](https://www.youtube.com/watch?v=wznoISlyMf0)

[Normalisierung einer relationalen Datenbank – Normalformen 1 bis 3](https://www.youtube.com/watch?v=wznoISlyMf0) von Stefan Macke (Klick auf das Bild öffnet YouTube)

Tipp: Vor jeder Zerlegung im Video pausieren, selbst einen Vorschlag notieren und dann vergleichen.

## Hauptaufgaben

**In jeder Hauptaufgabe übst du alle Schritte:** unnormalisierte Daten → 1. Normalform → 2. Normalform → 3. Normalform. Von Aufgabe zu Aufgabe werden die Daten schwieriger. Wie viele Tabellen entstehen, wie sie heißen und welche Spalten sie haben, entscheidest du selbst.

Vorher: Video, [durchgerechnetes Beispiel](Ressourcen/Beispiel_Schritt_fuer_Schritt.pdf) und [Spickzettel](Ressourcen/Spickzettel_Normalisierung.pdf).

| Nr. | Thema | Stufe | Excel | PDF | Zeit | Punkte |
|---|---|---|---|---|---|---|
| 1 | Softwareverteilung | Einstieg | [Aufgabe](Uebungen/Aufgabe_1_Softwareverteilung/Aufgabe_1_Arbeitsmappe.xlsx) · [Lösung](Uebungen/Aufgabe_1_Softwareverteilung/Aufgabe_1_Loesung.xlsx) | [Aufgabe](Uebungen/Aufgabe_1_Softwareverteilung/Aufgabe_1_Aufgabenblatt.pdf) · [Lösung](Uebungen/Aufgabe_1_Softwareverteilung/Aufgabe_1_Loesung.pdf) | 25 min | 14 |
| 2 | Schulungsbuchungen | Einstieg | [Aufgabe](Uebungen/Aufgabe_2_Schulungsbuchungen/Aufgabe_2_Arbeitsmappe.xlsx) · [Lösung](Uebungen/Aufgabe_2_Schulungsbuchungen/Aufgabe_2_Loesung.xlsx) | [Aufgabe](Uebungen/Aufgabe_2_Schulungsbuchungen/Aufgabe_2_Aufgabenblatt.pdf) · [Lösung](Uebungen/Aufgabe_2_Schulungsbuchungen/Aufgabe_2_Loesung.pdf) | 30 min | 16 |
| 3 | Serverdokumentation | Übung | [Aufgabe](Uebungen/Aufgabe_3_Serverdokumentation/Aufgabe_3_Arbeitsmappe.xlsx) · [Lösung](Uebungen/Aufgabe_3_Serverdokumentation/Aufgabe_3_Loesung.xlsx) | [Aufgabe](Uebungen/Aufgabe_3_Serverdokumentation/Aufgabe_3_Aufgabenblatt.pdf) · [Lösung](Uebungen/Aufgabe_3_Serverdokumentation/Aufgabe_3_Loesung.pdf) | 40 min | 18 |
| 4 | Zubehörbestellung | Übung | [Aufgabe](Uebungen/Aufgabe_4_Zubehoerbestellung/Aufgabe_4_Arbeitsmappe.xlsx) · [Lösung](Uebungen/Aufgabe_4_Zubehoerbestellung/Aufgabe_4_Loesung.xlsx) | [Aufgabe](Uebungen/Aufgabe_4_Zubehoerbestellung/Aufgabe_4_Aufgabenblatt.pdf) · [Lösung](Uebungen/Aufgabe_4_Zubehoerbestellung/Aufgabe_4_Loesung.pdf) | 45 min | 24 |
| 5 | Serviceeinsätze | Prüfungsniveau | [Aufgabe](Uebungen/Aufgabe_5_Serviceeinsaetze/Aufgabe_5_Arbeitsmappe.xlsx) · [Lösung](Uebungen/Aufgabe_5_Serviceeinsaetze/Aufgabe_5_Loesung.xlsx) | [Aufgabe](Uebungen/Aufgabe_5_Serviceeinsaetze/Aufgabe_5_Aufgabenblatt.pdf) · [Lösung](Uebungen/Aufgabe_5_Serviceeinsaetze/Aufgabe_5_Loesung.pdf) | 60 min | 28 |
| 6 | Zwei Datenquellen zusammenführen | Prüfungsniveau | [Aufgabe](Uebungen/Aufgabe_6_Datenquellen_zusammenfuehren/Aufgabe_6_Arbeitsmappe.xlsx) · [Lösung](Uebungen/Aufgabe_6_Datenquellen_zusammenfuehren/Aufgabe_6_Loesung.xlsx) | [Aufgabe](Uebungen/Aufgabe_6_Datenquellen_zusammenfuehren/Aufgabe_6_Aufgabenblatt.pdf) · [Lösung](Uebungen/Aufgabe_6_Datenquellen_zusammenfuehren/Aufgabe_6_Loesung.pdf) | 60 min | 28 |

### So arbeitest du mit der Excel-Datei

1. Datei herunterladen (auf GitHub: „Download raw file“) und in Excel öffnen.
2. Blatt **Start**: Anleitung, Regeln und die unnormalisierten Daten lesen.
3. Blätter **1. Normalform**, **2. Normalform**, **3. Normalform** nacheinander bearbeiten: Die Fläche ist leer, lege deine Tabellen selbst an. Schlüssel mit `(PK)` und `(FK)` kennzeichnen.
4. Mit der Lösungsdatei vergleichen. Sie hat dieselben drei Blätter und erklärt jeden Schritt. Andere Tabellennamen und eine andere Anordnung sind genauso richtig, solange Spalten und Schlüssel passen.

Ein SQL-Programm ist nicht nötig. Wer möchte, findet in jedem Aufgabenordner zusätzlich eine `.sql`-Datei mit den fertigen 3NF-Tabellen.

## Zusatzübungen

| Übung | Du übst | Excel | PDF | Zeit | Punkte |
|---|---|---|---|---|---|
| Fehlersuche Projektzeiten | Fehler gegen 1NF, 2NF, 3NF und Schlüssel erkennen | [Aufgabe](Uebungen/Fehler_1_Projektzeiten/Fehler_1_Arbeitsmappe.xlsx) · [Lösung](Uebungen/Fehler_1_Projektzeiten/Fehler_1_Loesung.xlsx) | [Aufgabe](Uebungen/Fehler_1_Projektzeiten/Fehler_1_Aufgabenblatt.pdf) · [Lösung](Uebungen/Fehler_1_Projektzeiten/Fehler_1_Loesung.pdf) | 30 min | 18 |
| Fehlersuche Switchports | Schlüssel, 3NF und Verknüpfungen prüfen | [Aufgabe](Uebungen/Fehler_2_Switchports/Fehler_2_Arbeitsmappe.xlsx) · [Lösung](Uebungen/Fehler_2_Switchports/Fehler_2_Loesung.xlsx) | [Aufgabe](Uebungen/Fehler_2_Switchports/Fehler_2_Aufgabenblatt.pdf) · [Lösung](Uebungen/Fehler_2_Switchports/Fehler_2_Loesung.pdf) | 35 min | 18 |
| Gemischter Test | Normalformen erkennen | [Aufgabe](Uebungen/Test_Normalformen_gemischt/Test_Arbeitsmappe.xlsx) · [Lösung](Uebungen/Test_Normalformen_gemischt/Test_Loesung.xlsx) | [Aufgabe](Uebungen/Test_Normalformen_gemischt/Test_Aufgabenblatt.pdf) · [Lösung](Uebungen/Test_Normalformen_gemischt/Test_Loesung.pdf) | 20 min | 16 |

## So lernt es sich nachhaltig

### Verteilt statt am Stück

| Termin | Inhalt |
|---|---|
| Tag 1 | Video, Beispiel, Aufgaben 1 und 2 |
| Tag 3 | Abruffragen (unten) ohne Unterlagen, Aufgaben 3 und 4 |
| Tag 7 | Fehlersuche Projektzeiten, Aufgabe 5 |
| Tag 12 | Aufgabe 6, Fehlersuche Switchports |
| Tag 20 | Gemischter Test, danach Aufgabe 4 noch einmal auf leerem Blatt |

Die Abstände sind ein Vorschlag. Entscheidend ist, dass zwischen den Durchgängen Zeit liegt.

### Arbeitsweise

1. **Erst selbst lösen, dann vergleichen.** Die Lösung zu lesen fühlt sich verständlich an, ersetzt aber das Abrufen nicht.
2. **Jeden Schritt in einem Satz begründen:** „Ich lagere X aus, weil X nur von Y abhängt.“
3. **Abhängigkeiten aus den Regeln ableiten, nicht aus den Beispieldaten.**
4. **Fehler notieren** und beim nächsten Termin zuerst diese Stellen wiederholen.
5. **Zu zweit erklären:** Eine Person zerlegt und begründet, die andere fragt „Wovon hängt das ab?“.

### Abruffragen

Erst antworten, dann aufklappen.

<details><summary>Was bedeutet X → Y?</summary>

Zu jedem Wert von X gehört genau ein Wert von Y.
</details>

<details><summary>Wann ist eine Relation in der 1. Normalform?</summary>

Alle Werte sind atomar, es gibt keine Wiederholungsgruppen, ein Primärschlüssel ist festgelegt.
</details>

<details><summary>Welche Art von Abhängigkeit verbietet die 2. Normalform?</summary>

Partielle Abhängigkeiten: Ein Nichtschlüsselattribut hängt nur von einem Teil eines zusammengesetzten Schlüssels ab.
</details>

<details><summary>Welche Art von Abhängigkeit verbietet die 3. Normalform?</summary>

Transitive Abhängigkeiten: Ein Nichtschlüsselattribut hängt über ein anderes, nicht eindeutiges Attribut vom Schlüssel ab.
</details>

<details><summary>Nennen Sie die drei Anomalien.</summary>

Einfüge-, Änderungs- und Löschanomalie.
</details>

<details><summary>Wann ist eine Zerlegung verlustfrei?</summary>

Wenn sich die Ausgangsdaten durch Join exakt wiederherstellen lassen, ohne fehlende und ohne erfundene Zeilen.
</details>

## Weitere Ressourcen

[Alle Ressourcen](Ressourcen/README.md): Video, Erklärungen, zusätzliche Übungen, Beiträge aus dem Fachinformatiker.de-Forum und ein Werkzeug zur Selbstkontrolle.

## Didaktischer Aufbau und Quellen

| Prinzip | Umsetzung hier | Quelle |
|---|---|---|
| Lösungsbeispiel, dann schrittweise weniger Hilfe | Beispiel ansehen → eigenständig lösen, Daten werden komplexer | [Atkinson, Renkl & Merrill (2003)](https://doi.org/10.1037/0022-0663.95.4.774) |
| Selbsterklärung | „Erst selbst erklären“ im Beispiel, Begründungen in jeder Lösung | [Weinstein, Madan & Sumeracki (2018)](https://pmc.ncbi.nlm.nih.gov/articles/PMC5780548/) |
| Abrufübung und verteiltes Lernen | Abruffragen, Terminplan | [Dunlosky et al. (2013)](https://doi.org/10.1177/1529100612453266) |
| Gemischtes Üben | Test mit durcheinander gewürfelten Normalformen | [Weinstein, Madan & Sumeracki (2018)](https://pmc.ncbi.nlm.nih.gov/articles/PMC5780548/) |
| Fehler finden und beheben, erst mit Vorwissen | Fehlersuche nach den ersten Aufgaben | [Große & Renkl (2007)](https://doi.org/10.1016/j.learninstruc.2007.09.008) |
| Konkrete Daten, Abhängigkeiten als Ausgangspunkt | Jede Aufgabe mit Beispielzeilen und fachlichen Regeln | Vertiefung: [Visual Feedback in Teaching Normalization](https://dl.acm.org/doi/10.1145/3735091.3737528), [Systematic Review (2026)](https://link.springer.com/article/10.1007/s10586-026-06166-x) |

Die lernpsychologischen Befunde stammen überwiegend aus allgemeinen Lernstudien, nicht speziell aus dem Datenbankunterricht.

## Umfang

Behandelt werden 1NF bis 3NF. Boyce-Codd-Normalform und höhere Normalformen sind nicht enthalten.
