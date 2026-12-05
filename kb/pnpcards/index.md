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
