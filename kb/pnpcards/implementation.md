# pnpcards – Implementierungsstand

← [pnpcards Index](index.md)

## Dateien unter `tex/latex/pnpcards/`

| Datei | Zweck |
|---|---|
| `pnpcards.cls` | Verarbeitet öffentliche Klassenoptionen und lädt das Layout |
| `pnpcards-common.sty` | Gemeinsamer Kartenkern: Aufteilung, Titel, Referenz, Validierung und Seitenboxen |
| `pnpcards-layout-a6cards.sty` | A6-Querformat, Standardlayout |
| `pnpcards-layout-a5cards.sty` | A5-Hochformat, unveränderte sequenzielle Kartenausgabe |
| `pnpcards-layout-a5imposed.sty` | A5-2-up-Sammlung, Seitenpaar-Ausgabe und Schnittlinie |

### Öffentliche API

| Befehl / Umgebung | Beschreibung |
|---|---|
| Klassenoption `a6cards` | Verwendet A6 quer (148 × 105 mm); Standard, wenn keine Layoutoption angegeben ist |
| Klassenoption `a5cards` | Verwendet A5 hochkant (148 × 210 mm) |
| Klassenoption `a5imposed` | Zwei A6-Karten untereinander auf A5 hochkant; Vorderseiten gemeinsam, dann Rückseiten |
| `\begin{a5card}[Referenz]{Titel} ... \end{a5card}` / `\BigCard` | Explizite A5-Karte in `a5cards` und `a5imposed` |
| `\begin{a6card}[Referenz]{Titel} ... \end{a6card}` / `\SmallCard` | Explizite A6-Karte in `a6cards` und `a5imposed` |
| `\begin{card}[Referenz]{Titel} ... \end{card}` | Alias je nach Layout; wählt in `a5imposed` A6 oder A5 nach Overflow |
| `\Card[Referenz]{Titel}{Inhalt}` | Öffentliche Kurzform für den jeweiligen `card`-Alias; das Inhaltsargument wird vorher tokenisiert |
| `\EnableCardDebugFrames` | Zeigt farbige Rahmen: Titel rot, Referenz magenta, Vorderseiteninhalt blau, Rückseiteninhalt grün |

Klassenoptionen stehen in der üblichen LaTeX-Position, zum Beispiel
`\documentclass[a5cards]{pnpcards}`. Die Auswahl der Seitengeometrie erfolgt vor
dem Laden von `geometry`; Layoutmaße für Inhaltsboxen werden anschließend aus
`\textwidth` und `\textheight` abgeleitet.

### Interne Helfer

| Befehl | Beschreibung |
|---|---|
| `\pnpcards@Area{w}{h}{align}{rahmenfarbe}{inhalt}` | Setzt einen fixen Box-Bereich (mit/ohne farbigen Debug-Rahmen) |
| `\pnpcards@PrintFront{titel}{frontbox}` | Rendert die Vorderseite in eine A6-Seitenbox |
| `\pnpcards@PrintBack{backbox}` | Rendert die Rückseite in eine A6-Seitenbox |
| `\pnpcards@OutputCard` | Layout-Hook: gibt Vorder-/Rückseitenboxen sequenziell aus oder sammelt sie für `a5imposed` |
| `\pnpcards@CardExplicitBreak` | Zählt und markiert `\newpage` innerhalb einer Karte |
| `\pnpcards@PageLimitError` | Meldet das Zwei-Seiten-Limit mit Kartenindex und nicht expandiertem Titeltext |
| `\pnpcards@CheckSplitHeight` | Prüft die gesplitteten Inhalte einschließlich schrumpfbarer Abstände auf Überhöhe |
| `\pnpcards@PrepareReference` | Setzt und validiert Referenztext und Zeilenzahl |
| `\pnpcards@PrepareTitle{titel}` | Setzt den Titel einmal fett mit 10 pt und wählt die verfügbare Breite |
| `\pnpcards@ScaleTitleBox` | Skaliert die gesetzte Titelbox gleichmäßig und kontrolliert abschließend ihre Abmessungen |
| `\pnpcards@CheckTitleMinimum` | Prüft die 7-pt-Untergrenze und meldet horizontale oder vertikale Ursachen |

### Interne Boxen

| Box | Zweck |
|---|---|
| `\pnpcards@cardcontent` | Gesamter gesammelter Karteninhalt |
| `\pnpcards@frontcontent` | Per `\vsplit` abgespaltener Vorderseiten-Teil |
| `\pnpcards@backcontent` | Per `\vsplit` abgespaltener Rückseiten-Teil |
| `\pnpcards@referencebox` | Referenzabsatz, maximal zwei Zeilen in 15 × 15 mm |
| `\pnpcards@titlebox` | Einmalig gesetzter und proportional eingepasster Titel |
| `\pnpcards@minimumtitlebox` | Temporäre Kopie für Mindestgrößen- und Skalierungsprüfung |
| `\pnpcards@frontpage`, `\pnpcards@backpage` | Gerenderte Karten-Vorder- und Rückseite, die das Layout ausgibt oder sammelt |

### Kernmechanismus (`card`-Umgebung)

1. `card` erhält einen dokumentweit fortlaufenden Index ab 1, sichert Titel und Referenz lokal und liest den Body direkt in eine offene `\vbox` (`\pnpcards@cardcontent`); erst nach dem vollständigen Body beginnt die Kartenausgabe. `\Card` delegiert und zählt genau einmal; sein Inhaltsargument wird davor normal tokenisiert.
2. Explizite Umbrüche werden beim Einsammeln gezählt; bereits zwei `\newpage` erzeugen einen Seitenlimitfehler, auch wenn Bereiche leer sind oder der letzte Umbruch am Ende steht.
3. `\vsplit` teilt bei `\pnpcards@frontbodyheight` → `\pnpcards@frontcontent`; `\splitbotmark` erkennt einen expliziten Break (`EXPLICIT-CARD-BREAK`). Die tatsächliche Packbarkeit der Splitbox wird unter Berücksichtigung schrumpfbarer Abstände geprüft.
4. Die Vorder- und Rückseite werden als Boxen gerendert. Bei leerem Rest wird eine leere Rückseitenbox erzeugt. Das Layout entscheidet anschließend über Ausgabe oder Sammlung.
5. Überhöhe oder Rest nach dem Rückseiten-Split sowie ein expliziter Break im Rückseiten-Split nach natürlichem Überlauf erzeugen einen `\PackageError`. Die Meldung nennt den Kartenindex und den nicht zusätzlich ausgeführten Titel als Text. Ein Fehler-PDF ist ungültig; weder sein Inhalt noch sein Vorhandensein sind zugesagt.

## Layoutmodule

Der gemeinsame Kern hält Karteninhalt, Titel-/Referenzbehandlung und
Seitenaufteilung zentral. Die drei Layoutmodule setzen Geometrie und wählen
die Ausgabestrategie, damit neue Layouts keine Kopien des Kartenkerns brauchen.
`a6cards` und `a5cards` geben jede gerenderte Vorder- und Rückseite wie bisher
direkt nacheinander aus.

`a5imposed` sammelt die Seitenboxen zweier A6-Karten. Beim zweiten fertigen
Kartenpaar werden zwei A5-Seiten ausgegeben: zuerst die beiden Vorderseiten,
dann die beiden Rückseiten. Die erste Karte steht auf beiden Seiten oben, die
zweite unten. Am Dokumentende wird eine einzelne ausstehende Karte mit leerem
unteren Platz ausgegeben. Jede Seite erhält mittig zwischen den Karten eine
graue 1px hohe Schnittlinie. Das Layout verwendet für jeden Platz weiterhin
138 × 95 mm Inhaltsfläche innerhalb des 148 × 105 mm großen A6-Bereichs.

### Bekannte Einschränkungen

- Referenzen verwenden 9 pt mit 11 pt Zeilenabstand; mehr als zwei Zeilen oder Überlauf sind Fehler.
- Titelboxen werden einzeilig ausgehend von 10 pt proportional auf Breite und Höhe eingepasst, auch oberhalb von 10 pt. Unter 7 pt folgt ein Fehler; exakt 7 pt sind zulässig. Formatierungen und feste Boxen werden mitskaliert, Titelmakros nur einmal ausgeführt. Eine Nulldimension begrenzt den Faktor nicht.
- Text, Absätze, Formatierung, Listen, Tabellen und direkt eingebundene Grafiken sind automatisiert geprüft. Inline-`\verb` ist im Environment geprüft, nicht allgemein im `\Card`-Inhaltsargument.
- `fancyvrb` mit `\SaveVerbatim`/`\UseVerbatim` ist als Verbatim-Workaround positiv geprüft. Floats, Fußnoten und Randnotizen erhalten keine Unterstützungsgarantie.

### Explizite Kartengrößen und adaptive Ausgabe

`a5cards` bietet `a5card` und verwendet `card` als Alias dafür; `a6cards`
bietet `a6card` und verwendet `card` als Alias dafür. In `a5imposed` stehen
`a5card` und `a6card` explizit zur Verfügung. Die Kurzbefehle heißen
`\BigCard` (A5) und `\SmallCard` (A6). `\Card` folgt weiterhin dem `card`-Alias
des jeweiligen Layouts.

Imposed-`card` prüft zuerst, ob der unskalierte Body auf die zwei A6-Seiten
passt. Bei Überlauf wird er als vollständige zweiseitige A5-Karte ausgegeben;
explizite Seitenumbrüche bleiben an derselben Stelle. Passt der Body auch auf
A5 nicht, bleibt der Build-Fehler mit Kartenindex und Titel bestehen.
A5-Karten werden sofort ausgegeben; unvollständige A6-Paare bleiben bis zum
zweiten A6-Mitglied oder bis zum Dokumentende zurückgestellt. Dadurch kann die
Ausgabereihenfolge von der Quellreihenfolge abweichen. Body-Font-Resizing und
Mindest-/Erforderlich-Fontgrößen-Diagnostik sind für ein separates Ticket
vorgesehen.


