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
| `pnpcards-layout-a4imposed.sty` | A4-2-up-Imposition vollständiger A5-Seitenpaare |

### Öffentliche API

| Befehl / Umgebung | Beschreibung |
|---|---|
| Klassenoption `a6cards` | Verwendet A6 quer (148 × 105 mm); Standard, wenn keine Layoutoption angegeben ist |
| Klassenoption `a5cards` | Verwendet A5 hochkant (148 × 210 mm) |
| Klassenoption `a5imposed` | Zwei A6-Karten untereinander auf A5 hochkant; Vorderseiten gemeinsam, dann Rückseiten |
| Klassenoption `a4imposed` | Zwei A5-Seitenpaare nebeneinander auf A4 quer; Rückseitenreihenfolge für Duplexdruck umgekehrt |
| `\SetCardContentFontSize{<größe>}` | Setzt global die Body-Schriftgröße in der Präambel; Standard: 10 pt |
| `\SetCardMinimumContentFontSize{<größe>}` | Setzt die kleinste reguläre Body-Schriftgröße; Standard: 7 pt |
| `\begin{a5card}[Referenz]{Titel} ... \end{a5card}` / `\BigCard` | Explizite A5-Karte in `a5cards`, `a5imposed` und `a4imposed` |
| `\begin{a6card}[Referenz]{Titel} ... \end{a6card}` / `\SmallCard` | Explizite A6-Karte in `a6cards`, `a5imposed` und `a4imposed` |
| `\begin{card}[Referenz]{Titel} ... \end{card}` | Alias je nach Layout; wählt in `a5imposed` und `a4imposed` A6 oder A5 nach Overflow |
| `\Card[Referenz]{Titel}{Inhalt}` | Öffentliche Kurzform für den jeweiligen `card`-Alias; das Inhaltsargument wird vorher tokenisiert |
| `\begin{a6picturecard}[Referenz]{Titel}{Bild} ... \end{a6picturecard}` | Explizite A6-Bildkarte; Bild auf der Rückseite zentriert und aspektgerecht skaliert |
| `\begin{a5picturecard}[Referenz]{Titel}{Bild} ... \end{a5picturecard}` | Explizite A5-Bildkarte; Bild auf der Rückseite zentriert und aspektgerecht skaliert |
| `\begin{picturecard}[Referenz]{Titel}{Bild} ... \end{picturecard}` | Layoutabhängige Bildkarte; A6 direkt, adaptive wählt A5 |
| `\SmallPictureCard[Referenz]{Titel}{Bild}[Text]` | A6-Bildkarten-Kurzform mit optionalem Vorderseitentext |
| `\BigPictureCard[Referenz]{Titel}{Bild}[Text]` | A5-Bildkarten-Kurzform mit optionalem Vorderseitentext |
| `\PictureCard[Referenz]{Titel}{Bild}[Text]` | Layoutabhängige Bildkarten-Kurzform mit optionalem Vorderseitentext |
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
| `\pnpcards@PrintPictureBack` | Rendert ein zentriertes, aspektgerecht skaliertes Bild auf der Rückseite |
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

1. `card` erhält einen dokumentweit fortlaufenden Index ab 1, sichert Titel und Referenz lokal und speichert den Body für Größenversuche und Rendering; erst nach Auswahl der passenden Skalierung beginnt die Kartenausgabe. `\Card` delegiert und zählt genau einmal; sein Inhaltsargument wird davor normal tokenisiert.
2. Explizite Umbrüche werden beim Einsammeln gezählt; bereits zwei `\newpage` erzeugen einen Seitenlimitfehler, auch wenn Bereiche leer sind oder der letzte Umbruch am Ende steht.
3. `\vsplit` teilt bei `\pnpcards@frontfitheight` → `\pnpcards@frontcontent`; `\splitbotmark` erkennt einen expliziten Break (`EXPLICIT-CARD-BREAK`). Bei verkleinerten Bodies lassen die Fit-Höhen unten 1,5 mm Reserve, damit sichtbare Glyphen trotz TeX-Boxmetriken innerhalb der Inhaltsfläche bleiben. Die tatsächliche Packbarkeit der Splitbox wird unter Berücksichtigung schrumpfbarer Abstände geprüft.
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
unteren Platz ausgegeben. Die graue gestrichelte Schnittlinie erscheint nur auf
der Vorderseite. Das Layout verwendet für jeden Platz weiterhin 138 × 95 mm
Inhaltsfläche innerhalb des 148 × 105 mm großen A6-Bereichs.

`a4imposed` setzt die Karten- und Titelbreite nach der A4-Geometrie explizit
auf die 138-mm-Inhaltsbreite einer einzelnen A5-Seite zurück; dadurch wird der
Titel nicht fälschlich gegen die volle A4-Breite skaliert. Es sammelt
vollständige A5-Vorder-/Rückseitenpaare, unabhängig davon,
ob sie von zwei imposed A6-Karten oder einer A5-Karte stammen. Jeweils zwei
Paare werden auf A4 quer ausgegeben: vorne erstes Paar links und zweites rechts,
auf der Rückseite zweites Paar links und erstes rechts. Ein einzelnes
ausstehendes Paar wird am Dokumentende ausgegeben; seine Vorderseite steht
links und seine Rückseite rechts, jeweils die andere Hälfte bleibt leer.
Die graue gestrichelte Schnittführung zwischen den A5-Seiten erscheint nur auf
der Vorderseite.

### Bekannte Einschränkungen

- Referenzen verwenden 9 pt mit 11 pt Zeilenabstand; mehr als zwei Zeilen oder Überlauf sind Fehler.
- Titelboxen werden einzeilig ausgehend von 10 pt proportional auf Breite und Höhe eingepasst, auch oberhalb von 10 pt. Unter 7 pt folgt ein Fehler; exakt 7 pt sind zulässig. Formatierungen und feste Boxen werden mitskaliert, Titelmakros nur einmal ausgeführt. Eine Nulldimension begrenzt den Faktor nicht.
- Text, Absätze, Formatierung, Listen, Tabellen und direkt eingebundene Grafiken sind automatisiert geprüft. Durch das wiederholte Setzen für Skalierungsversuche ist Inline-`\verb` weder im Environment noch allgemein im `\Card`-Inhaltsargument unterstützt.
- `fancyvrb` mit `\SaveVerbatim`/`\UseVerbatim` ist als Verbatim-Workaround positiv geprüft. Floats, Fußnoten und Randnotizen erhalten keine Unterstützungsgarantie.

### Explizite Kartengrößen und adaptive Ausgabe

`a5cards` bietet `a5card` und verwendet `card` als Alias dafür; `a6cards`
bietet `a6card` und verwendet `card` als Alias dafür. In `a5imposed` und
`a4imposed` stehen
`a5card` und `a6card` explizit zur Verfügung. Die Kurzbefehle heißen
`\BigCard` (A5) und `\SmallCard` (A6). `\Card` folgt weiterhin dem `card`-Alias
des jeweiligen Layouts.

Imposed-`card` skaliert zuerst innerhalb der A6-Grenze. Passt der Inhalt auch
bei der Mindestschriftgröße nicht, wird er als vollständige zweiseitige
A5-Karte mit neu berechneter Skalierung ausgegeben; explizite Seitenumbrüche
bleiben an derselben Stelle. In `a4imposed` wird auch diese vollständige
A5-Ausgabe für die A4-Imposition gesammelt. Passt der Body auch auf A5 nicht,
bleibt der Build-Fehler mit Kartenindex und Titel bestehen.
`a5imposed` gibt A5-Karten sofort aus; unvollständige A6-Paare bleiben bis zum
zweiten A6-Mitglied oder bis zum Dokumentende zurückgestellt. `a4imposed`
stellt vollständige A5-Seitenpaare zusätzlich zurück, bis ein zweites Paar
bereit ist. Dadurch kann die Ausgabereihenfolge von der Quellreihenfolge
abweichen. Die globale Body-Schriftgröße ist mit
`\SetCardContentFontSize{<größe>}` in der Präambel einstellbar; der
Standardwert ist 10 pt. `\SetCardMinimumContentFontSize{<größe>}` setzt die
Mindestgröße, standardmäßig 7 pt; sie darf nicht größer als die reguläre
Schriftgröße sein. Explizit getrennte Vorder- und Rückseiten werden unabhängig
skaliert; Inhalte ohne expliziten Umbruch teilen sich einen Skalierungsfaktor.
Eigene Schriftgrößen im Body werden mit demselben Faktor relativ verkleinert.

## Bildkarten

Die öffentlichen Umgebungen `a6picturecard`, `a5picturecard` und `picturecard`
sowie die Kurzformen `\SmallPictureCard`, `\BigPictureCard` und `\PictureCard`
ersetzen die Rückseite durch ein einzelnes Bild. Der Vorderseitentext folgt der
bestehenden Skalierung und Mindestgrößen-Fehlermeldung; explizite
Seitenumbrüche werden abgelehnt.

Die Bildkarten folgen denselben Größenregeln wie die jeweiligen Karten:
`a6picturecard` und `a5picturecard` erzwingen ihr Format, `picturecard` folgt
dem layoutabhängigen `card`-Alias und wählt in `a5imposed` und `a4imposed`
direkt A5 anstelle eines imposed A6-Slots. Der Vorderseiten-Inhalt wird einmal
eingesammelt und auf eine Front-Seite gesplittet; ein Rest oder ein expliziter
Break führt zum Fehler. Die Rückseite rendert das Bild mit `keepaspectratio`,
skaliert auf die größte Größe, die in den kompletten Rückseiten-Inhaltsbereich
passt, und zentriert es horizontal und vertikal.

Intern stellt `\pnpcards@PrintPictureBack` die Rückseite mit dem eingebundenen
Bild her; `\pnpcards@RenderPictureCard` splittet den Vorderseiten-Inhalt,
rendert Vorder- und Rückseite und gibt das Kartenpaar über
`\pnpcards@OutputCard` aus. `\pnpcards@FindPictureCardScale` wählt die
Vorderseiten-Schriftgröße über eine Binärsuche zwischen 1000 und der
Mindestfaktor-Grenze aus; bei überschrittenem Zwei-Seiten-Limit oder
Mindestgrößen-Fehler folgen `\pnpcards@PicturePageBreakError` bzw.
`\pnpcards@PictureContentMinimumError`.


