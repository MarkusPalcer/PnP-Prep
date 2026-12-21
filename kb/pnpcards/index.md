# pnpcards – Index

← [Index](../index.md)

## Unterseiten

| Datei | Inhalt |
|---|---|
| [design.md](design.md) | Layout-Entscheidungen, Maße |
| [implementation.md](implementation.md) | Aktueller Stand von pnpcards.cls |
| [tickets.md](tickets.md) | Alle Tickets 05–11 im Überblick |
| [syntax.md](syntax.md) | Gewünschte Nutzersyntax |

## Kurzfakten

- `a4imposed` setzt zwei A5-Seitenpaare nebeneinander auf A4 quer.
- Klasse: `tex/latex/pnpcards/pnpcards.cls`; gemeinsamer Kern und Layoutmodule
  liegen daneben in `tex/latex/pnpcards/`
- Gewählte Implementierungsvariante: **Variante 1** (Inhalt sammeln + automatisch teilen)
- Seitenformat: `a6cards` (Standard, A6 quer), `a5cards` (A5 hochkant) oder
  `a5imposed` (zwei A6-Karten auf A5 hochkant), max. 5 mm Außenrand
- Titelbereich: 15 mm hoch, nur auf Seite 1
- Abstand Titel→Inhalt: 2 mm
- Seitenlimit pro Karte: 2 (4-Seiten-Karte ist für später geplant)

## Entscheidungs- und Titel-Fixtures (87–92)

`pnp-decision` ist nicht per Default geladen; Fixtures laden ihn mit
`\RequirePackage[most]{tcolorbox}` + `\RequirePackage{pnp-decision}` (die
`most`-Option liefert die tcolorbox-Bibliotheken `skins`/`breakable`, sonst
schlagen die `enhanced`/`breakable`-Keys fehl).

Eine `\begin{card}`-Karte erzeugt zwei Seiten (Vorderseite/Rückseite). Füllt
der Inhalt die Vorderseite, erscheint er auf beiden Seiten; ist er zu hoch für
die Vorderseite, wandert die gesamte Entscheidung auf die Rückseite
(rule b, `\goodbreak` vor dem Entscheidungsbox). Eine saubere Aufteilung
condition+pass / fail über die Seiten ist über das Karten-Harness nicht
direkt beobachtbar, da `\vsplit` nicht innerhalb der einzelnen
tcolorbox-Entscheidung aufteilt.

| Fixture | Testet |
| --- | --- |
| 87 | Entscheidung rendert condition→pass→fail in Reihenfolge |
| 88 | rule b: zu hohe Entscheidung wandert komplett auf die Rückseite |
| 89 | mehrere Passes in Quellreihenfolge vor dem fail |
| 90 | langer condition bleibt mit dem pass zusammen (nobreak) |
| 91 | mehrere Passes + fail, Hohe |
| 92 | Titel-Upscale ohne Obergrenze (`\pnpcards@ScaleTitleBox`) |

Fixtures 87–91 nutzen ASCII-Text, da Umlaute beim PDF-Text-Extrahern als
separates `¨`-Glyph erscheinen und Assertions dadurch fragil werden.

## 02-a6-Geometrie Bisect (aufgelöst)

`git bisect` über `77b9161` (Test eingefügt) bis `e8e11e6` (HEAD) zeigte:
**kein Commit in diesem Bereich lässt `02-a6-geometry` rot werden.** Clean
HEAD (`e8e11e6`) besteht die Geometrie-Tests (231 ok / 0 failed / 120 skipped)
sowie die Suite mit den Penalties in `pnp-decision.sty` (256 ok / 0 failed).
Der berichtete ~0,5-mm-Offset (Textzeile über dem Content-Frame) reproduziert
sich nicht — er war entweder transient oder durch uncommittete Änderungen
verursacht, nicht durch einen Regressions-Commit. Kein Fix nötig.
