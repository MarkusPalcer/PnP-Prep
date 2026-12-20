# Offene Fragen

Diese Seite sammelt dauerhafte, noch ungeklärte Projektfragen. Halte den
Kontext, die konkret zu klärende Frage und ihren Status fest. Übernimm eine
geklärte Entscheidung in die zuständige Wissensbasis-Seite und entferne den
erledigten Eintrag anschließend.

## Fragen

### Seite 2/Pfanne der `decision`-Umgebung in pnpcards: interne Schnitte nicht beobachtbar (offen)

Die Planung (Fixtures 90/91/92 für Regeln c/d/e) setzte voraus, dass die
Decision-Box intern zwischen Pass-Einträgen bzw. innerhalb einer Box geschnitten
werden kann. Tatsächlich trennt pnpcards' `\vsplit` nur zwischen den
Top-Level-tcolorboxes, nicht innerhalb einer Box. Offen:
- Sollen Regeln d/e (pass1|pass2 bzw. innerhalb einer Box) in pnpcards-Karten
  überhaupt getestet werden, oder braucht es eine Änderung am Karten-Splitting
  (z.B. Pass-/Fail-Bereiche als eigene Top-Level-Boxen statt einer Box)?
- Die neuen Fixtures 88–91 prüfen beobachtbare Endzustände, aber sie fehlen auf
  der Original-Version nicht strikt (Red-Green), weil `\vsplit` bei geringer
  Überfüllung ohnehin am besten gefüllten Punkt trennt. Status: Dokumentation
  akzeptiert das; strikte Red-Green-Tests nur wenn interne Schnitte möglich
  gemacht werden.