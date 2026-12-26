# pnpcards – Design & Layout

← [pnpcards Index](index.md)

## Seitenmaße

| Größe | Wert | LaTeX-Variable |
|---|---|---|
| Layoutoptionen | `a6cards` (Standard): A6 quer, 148 × 105 mm; `a5cards`: A5 hochkant, 148 × 210 mm; `a5imposed`: zwei A6 quer auf A5 hochkant; `a4imposed`: zwei A5-Seitenpaare auf A4 quer, 297 × 210 mm | Klassenoptionen |
| Rand | max. 5 mm | `margin=5mm` |
| Titelbereich | 15 mm | `\pnpcards@titleheight` |
| Titelbreite | 138 mm ohne bzw. 121 mm mit Referenz | `\pnpcards@contentwidth`, `\pnpcards@titlewithreferencewidth` |
| Referenzbereich | 15 × 15 mm oben rechts innerhalb des Randes | `\pnpcards@referencewidth` |
| Abstand Titel→Referenz | 2 mm, nur bei vorhandener Referenz | `\pnpcards@frontgap` |
| Abstand Titel→Inhalt | 2 mm | `\pnpcards@frontgap` |
| Vorderseite Body-Höhe | `\textheight - 15mm - 2mm` | `\pnpcards@frontbodyheight` |
| Rückseite Body-Höhe | `\textheight` | `\pnpcards@backbodyheight` |

Die Ruby-Tests leiten Seiten-, Titel-, Inhalts- und Referenz-Boundaries aus einer
Seitengröße ab, statt A6-spezifische Boundary-Konstanten zu pflegen. Die
Seitengröße wird als Hash mit `width` und `height` übergeben; die Ergebnisse
verwenden kurze Namen ohne `expected`-Präfix.

## Seitenstruktur

**Vorderseite (Seite 1 jeder Karte):**
```
┌─────────────────────────────────────┐
│  Titel (bold)         [Referenz]    │  ← 15 mm
├─────────────────────────────────────┤  ← 2 mm Abstand
│                                     │
│           Karteninhalt              │  ← Rest der Höhe
│                                     │
└─────────────────────────────────────┘
```

**Rückseite (Seite 2):**
```
┌─────────────────────────────────────┐
│                                     │
│      Überlaufinhalt / leer          │  ← volle Höhe
│                                     │
└─────────────────────────────────────┘
```

Die Klassenoption `a6cards` verwendet das A6-Querformat und ist der Standard,
wenn keine Layoutoption angegeben ist. `a5cards` verwendet A5-Hochformat.
Beide Formate behalten dieselben Rand-, Titel- und Abstandswerte; die
Vorder- und Rückseiten-Inhaltsbereiche wachsen mit der gewählten Seitenhöhe.
Eine Karte ohne Überlauf erzeugt genau zwei PDF-Seiten im gewählten Format.
Die Rückseite ist vollständig unbedruckt — auch vor der nächsten Karte und im
Debug-Modus; weder Text noch Grafiken oder Rahmen dürfen darauf erscheinen.

`a5imposed` verwendet A5 hochkant als Druckbogen und erhält pro Kartenplatz das
A6-Querformat einschließlich des bestehenden 5-mm-Rands und der
Titel-/Inhaltsaufteilung. Zwei Karten stehen untereinander. Für jedes Paar
erscheint zuerst eine Vorderseiten-Seite (erste Karte oben, zweite unten),
danach eine Rückseiten-Seite an denselben Positionen. Eine graue, gestrichelte
Schnittlinie liegt mittig zwischen den beiden A6-Plätzen und erscheint nur auf
der Vorderseiten-Seite. Bei einer einzelnen letzten Karte bleibt der untere
Platz leer; die Schnittlinie bleibt auf der Vorderseite vorhanden. Ein
Seitenpaar wird ausgegeben, sobald zwei Karten gesammelt wurden, oder beim
Dokumentende, wenn noch eine Karte aussteht.

`a4imposed` behält die Kartenregeln von `a5imposed` bei, verwendet aber A4 quer
als Druckbogen und setzt zwei vollständige A5-Seitenpaare nebeneinander.
Zunächst stehen die Vorderseiten der ersten und zweiten A5-Seitenpaare links
und rechts; auf der Rückseite ist die Reihenfolge für Duplexdruck mit kurzer
Kante umgekehrt: links die Rückseite des zweiten Paares, rechts die des ersten.
Damit lautet die tatsächliche Seitengruppierung `{1, 3}`, `{4, 2}`. Ein
A5-Seitenpaar kann aus zwei imposed A6-Karten oder einer einzelnen A5-Karte
bestehen. A5-Seitenpaare werden bis zum Vorliegen eines zweiten Paares
zurückgestellt. Ein unvollständiges letztes A4-Paar wird am Dokumentende
ausgegeben; auf der Vorderseite steht es links und auf der Rückseite rechts,
jeweils die andere Hälfte bleibt leer. Die graue, gestrichelte A5-Schnitt-
führung erscheint nur auf der Vorderseite.

In `a5imposed` sammelt `a6card` weiterhin zwei Karten für den A5-Druckbogen.
`a5card` gibt vollständige A5-Vorder- und Rückseiten sofort aus. In
`a4imposed` werden diese A5-Seitenpaare zusätzlich für die A4-Imposition
zurückgestellt. der layoutabhängige Alias `card` skaliert A6-Inhalt zuerst bis zur Mindestgröße
und fällt andernfalls auf zwei vollständige A5-Seiten zurück, wobei die
Skalierung neu berechnet wird. Explizite `\newpage`-Umbrüche bleiben beim
Rückfall erhalten. Inhalte, die auch bei A5 und Mindestgröße überlaufen,
verursachen einen Kompilierungsfehler.

Ein unvollständiges A6-Paar bleibt zurückgestellt, während A5-Karten sofort
ausgegeben werden. Eine A5-Ausgabe kann daher vor dem früher begonnenen,
unvollständigen A6-Paar erscheinen. `a5cards` und `a6cards` stellen
entsprechend `a5card` beziehungsweise `a6card` bereit und verwenden `card` als
Alias. Die globale Body-Schriftgröße ist über
`\SetCardContentFontSize{<größe>}` in der Präambel einstellbar; standardmäßig
gilt 10 pt. `\SetCardMinimumContentFontSize{<größe>}` setzt die Mindestgröße,
standardmäßig 7 pt. Explizite Vorder- und Rückseiten werden unabhängig
skaliert, natürlich überlaufender Inhalt gemeinsam. Eigene Schriftgrößen im
Body werden relativ mit skaliert.

Der Referenzbereich erscheint nur für eine nicht leere Referenz auf der eigenen Vorderseite und hat im Debug-Modus einen eigenen Rahmen. Fehlende, leere, reine Leerraum- und `\relax`-Referenzen gelten als nicht gesetzt. Die Referenz wird unskaliert mit 9 pt und 11 pt Zeilenabstand auf höchstens zwei Zeilen gesetzt; `WdZ. 567` passt einzeilig und `WdZ. 567 \linebreak Wdz. 567` zweizeilig. Expliziter und automatischer Umbruch sind möglich; nicht passende oder zu lange Referenzen werden abgewiesen.

Titel bleiben einzeilig und werden pro Karte proportional bis zur verfügbaren Breite oder Höhe vergrößert oder verkleinert. Die feste Basisgröße beträgt 10 pt, die effektive Mindestgröße 7 pt; eine Obergrenze von 10 pt gibt es nicht. Ohne Referenz sind 138 mm, mit Referenz 121 mm verfügbar. Ein Titel, der selbst bei 7 pt nicht passt, verursacht einen gezielten Fehler. Ein leerer Titel bleibt leer; die Titelanpassung skaliert Referenz, Rahmen und Body nicht mit. Die Body-Skalierung erfolgt unabhängig.

Der Body des `card`-Environments wird für Skalierungsversuche und die Ausgabe
wiederholt gesetzt. Text, Absätze, Formatierung, Listen, `tabular` und direkt
eingebundene Grafiken sind automatisiert geprüft. Inline-`\verb` ist wegen der
wiederholten Ausführung nicht unterstützt. `fancyvrb`-gespeicherter
Verbatim-Inhalt ist als Workaround geprüft. Globale Seiteneffekte können bei
Skalierungsversuchen mehrfach ausgeführt werden. Floats, Fußnoten und
Randnotizen erhalten keine Unterstützungsgarantie.

