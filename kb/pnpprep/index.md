# pnpprep – Index

← [Index](../index.md)

`pnpprep` ist die bestehende, fertige LaTeX-Klasse im Projekt.
pnpcards ist eine separate neue Klasse und hängt nicht von pnpprep ab.

## Dateien

| Datei | Zweck |
|---|---|
| `pnpprep.cls` | Hauptklasse |
| `pnp-blueprint.sty` | Blueprint-System (Blueprints = typisierte Datensätze) |
| `pnp-decision.sty` | Entscheidungsbäume |
| `pnp-panel.sty` | Panel-Layout |
| `pnp-speech.sty` | Sprechblasen |
| `pnp-music.sty` | Musiknotizen |
| `pnp-todo.sty` | ToDo-Marker |
| `pnp-gm.sty` | Spielleiter-Notizen |
| `pnp-structuredbox.sty` | Strukturierte Boxen |
| `pnp-dsa.sty` | DSA-spezifische Elemente |

## Spielleiterinformationen

`pnp-gm.sty` stellt die Umgebung `gm` und den Befehl `\gmnote` mit einer
schwarzen vertikalen Linie links neben dem Absatz bereit. `\gmitem` ist eine
Erweiterung von `\item` für normale `itemize`-Umgebungen; aufeinanderfolgende
`\gmitem`-Einträge zeigen eine durchgehende Linie links neben den
Aufzählungspunkten. Die Abstände zwischen Aufzählungspunkten sollen gleich
bleiben, unabhängig davon, ob benachbarte Einträge `\gmitem` oder `\item`
verwenden. Der Test `Itemize bullets have equal vertical spacing` in
`test/unit/pnpprep/pnp-gm/01-gm-rules-tests.rb` prüft dieses Verhalten.

## Blueprint-System

Das Blueprint-System (`pnp-blueprint.sty`) ist das komplexeste Paket.
Es ermöglicht typisierte, wiederverwendbare Datensätze in LaTeX.
Tests dafür: `test/unit/pnpprep/pnp-blueprint/` und `test/integration/pnpprep/blueprint-panel/`

## Architektur-Prinzip (aus `doc/implementation/`)

Alle pnpprep-Pakete folgen einem **Collect → Validate → Render**-Muster:
1. Kind-Environments sammeln Daten in internen Sequenzen/Token-Listen
2. Validierung prüft Kardinalitäten und Strukturregeln (hart, kein stilles Fallback)
3. Rendering ist ein deterministischer Post-Parse-Pass

Gemeinsame Hilfsfunktionen in `pnp-structuredbox.sty`:
- `\pnp_struct_require_exactly_one:nnnn`
- `\pnp_struct_require_at_least_one:nnn`
- `\pnp_struct_render_thin_separator:`

Implementierungssprache: `expl3` + `xparse`

**Relevanz für pnpcards:** pnpcards ist eine eigene Klasse (nicht Paket) und nutzt diese Infrastruktur nicht direkt — aber das Muster (sammeln, validieren, ausgeben) gilt auch dort.

## Seitenumbruch-Verhalten von `decision` (pnp-decision.sty)

`__pnp_decision_render:` setzt TeX-Penalty-Brüche an den Trennern: `\goodbreak`
vor dem äußeren tcolorbox (regel b), `\nobreak` zwischen Condition- und
Pass-Box (verhindert Umbrug zwischen Kopf und Pass) und `\goodbreak` zwischen
Pass- und Fail-Box (regel a). `__pnp_decision_render_multi:NN` setzt
`\goodbreak` zwischen mehrere Pass-/Fail-Einträge (regel d). Jede Box ist
`breakable`, sodass ein einzelner überlanger Bereich zuletzt (regel e) innerhalb
der Box geschnitten werden kann.

**Wichtige Architektur-Fund für pnpcards-Tests:** Der Karten-Inhalt wird von
pnpcards per `\vsplit` auf `frontfitheight` (≈88 mm A6-Front) geschnitten. Dieser
`\vsplit` trennt nur zwischen den *Top-Level*-tcolorboxes
(condition/pass/fail) des äußeren Decision-Box — nicht *innerhalb* einer Box.
Folge: Eine Aufteilung zwischen mehreren Pass-Einträgen (pass1|pass2 innerhalb
der Pass-Box) oder eine Aufteilung *innerhalb* einer einzelnen Box ist im
pnpcards-Kontext kein `\vsplit`-Bruchpunkt; `\vsplit` bricht vor/nach der ganzen
Box (bzw. vor der Decision-Box). Fixtures 88–91 prüfen daher die beobachtbaren
Verhalte (Pass|Fail-Schnitt, ganzes Decision auf die nächste Seite,
Condition-Tranding-Verhinderung, mehrere Passes auf Front). Striktes Red-Green
(fixtures fehlen ohne die Penalties) lässt sich für diese Inhaltsgrößen nicht
zuverlässig erzwingen, weil `\vsplit` bei geringer Überfüllung ohnehin am
besten gefüllten Punkt trennt. Die Penalties sind trotzdem sinnvoll (Regeln/der
Robustheit), ändern aber für die getesteten Größen nicht das Ergebnis.

Tests: `test/unit/pnpprep/pnpcards/88`–`91` (ein `.tex`-Fixture pro Regel).

## Sprachausgabe (`speech`)

Das Paket `pnp-speech.sty` definiert die Umgebung `speech` (kursiver, zeilenumbruch-
bewahrender Verbatim-Text). Es ist **nicht mehr** über `pnp-defaults.sty` geladen
(das gemeinsam von pnpprep und pnpcards genutzt wird), sondern wird exklusiv von
`pnpprep.cls` eingebunden (`\RequirePackage{pnp-speech}`). Die `speech`-Umgebung
steht damit nur im `pnpprep`-Kontext zur Verfügung, nicht mehr in `pnpcards`-Karten.
Die entsprechenden Kartentests (`84-pnp-defaults-speech`) wurden entfernt.

## Schriftgrößen-Toleranz in Titeltests

Die exakten Titelgrößen-Tests (`47-title-exact-10-pt`, `48-title-exact-7-pt`) erlauben
nun eine Abweichung von 0,1 pt statt 0,01 pt/0,05 pt, da geräteabhängige
Schriftmetriken die gerenderte Höhe geringfügig verschieben können.

## Titelskalierung ohne Obergrenze (`\pnpcards@ScaleTitleBox`)

`\pnpcards@ScaleTitleBox` (pnpcards-common.sty:154) skaliert den Titel-Box nach
oben und unten: Der Skalierfaktor ist `min(available_width/box_width, titleheight/box_height)`
und wird nur *verkleinert*, bis die Box in den Titel-Bereich (15 mm hoch) passt.
Es gibt **keine Obergrenze** bei 1×: kurze Titel werden hochskaliert, bis sie den
Titel-Bereich ausfüllen (Gemessen: „Hi“ von 6,9 pt natürlich auf 42,68 pt =
15 mm hochskaliert).

Tests:
- `92-title-upscale.{tex,tests.rb}`: kurzer Titel wird über seine natürliche
  Größe hinaus hochskaliert (skalierte Höhe > natürliche Höhe, füllt den
  Titel-Bereich).
- Die Untergrenze von 7 pt (0,7 × 10 pt) wird bereits durch
  `44-title-below-minimum-width` und `49-title-just-below-7-pt` abgedeckt
  (zu langer Titel → `\pnpcards@TitleMinimumError`, Build schlägt fehl).

Ausgewertete, aber nicht umgesetzte Testideen:
- „Titel knapp über 7 pt, assertiere >= 7 pt“: **kein guter Testfall**, da kurze
  Titel hochskaliert (auf ~42 pt) und lange Titel an den Bereichgrenzen
  herunterskaliert werden. Eine zuverlässige Größe „knapp über 7 pt“ lässt sich
  nicht konstruieren.
- „Kleinster hinzugefügte Buchstabe → Build schlägt fehl, weil < 7 pt nicht
  erlaubt“: **bereits abgedeckt** durch `44` und `49` (zu breiter Titel bei
  0,7-facher Skalierung → Kompilierfehler).

