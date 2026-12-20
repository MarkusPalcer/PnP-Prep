# pnpcards – Syntax

← [pnpcards Index](index.md)

## Layoutoptionen

```latex
% A6 quer wird auch ohne Option verwendet
\documentclass{pnpcards}

% Layout explizit wählen
\documentclass[a6cards]{pnpcards}
\documentclass[a5cards]{pnpcards}
\documentclass[a5imposed]{pnpcards}
\documentclass[a4imposed]{pnpcards}
```

`a6cards` erhält das bisherige A6-Querformat (148 × 105 mm) und ist der
Standard. `a5cards` wählt A5 hochkant (148 × 210 mm). Beide Optionen behalten
die bisherigen Rand-, Titel- und Abstandsmaße bei.

`a5imposed` setzt zwei Karten im bestehenden A6-Querformat untereinander auf
eine A5-Hochformatseite. Die Vorderseiten beider Karten werden gemeinsam
ausgegeben, gefolgt von ihren Rückseiten an denselben Positionen. Eine graue,
gestrichelte Schnittlinie markiert die Mitte nur auf der Vorderseite. Bei einer
ungeraden Kartenzahl bleibt der untere Platz des letzten Seitenpaars leer.
Seitenpaare werden nach jeweils zwei Karten oder am Dokumentende ausgegeben.

`a4imposed` verwendet dieselben Kartenregeln, setzt aber vollständige
A5-Seitenpaare nebeneinander auf A4 quer. Die Vorderseiten erscheinen in
Quellreihenfolge; auf der Rückseite ist die Reihenfolge für Duplexdruck mit
kurzer Kante umgekehrt (`{1, 3}`, `{4, 2}`). Ein Seitenpaar kann sowohl aus
zwei imposed A6-Karten als auch aus einer einzelnen A5-Karte entstehen. Die
A5-Paare werden bis zu einem zweiten Paar zurückgehalten; bleibt am
Dokumentende eines übrig, steht es links und die rechte Hälfte bleibt leer.
Die graue gestrichelte Schnittführung zwischen den A5-Seiten erscheint nur
auf Vorderseiten.

## Schriftgröße des Karteninhalts

Der Karteninhalt verwendet standardmäßig 10 pt. Bei Überlauf wird die reguläre
Schriftgröße automatisch bis zur Mindestgröße verkleinert, standardmäßig 7 pt.
Beide Werte können nur in der Dokumentpräambel geändert werden:

```latex
\documentclass{pnpcards}
\SetCardContentFontSize{12pt}
\SetCardMinimumContentFontSize{8pt}
```

Beide Argumente sind TeX-Punktgrößen; die Mindestgröße darf die reguläre Größe
nicht überschreiten. Die Einstellung gilt für alle Karten und Layoutmodi und
verändert weder Titel noch Referenzen. Eigene Body-Schriftgrößen werden mit
demselben Faktor relativ skaliert.

Mit explizitem `\newpage` werden Vorder- und Rückseite unabhängig skaliert.
Ohne expliziten Umbruch wird der gesamte Inhalt mit einem gemeinsamen Faktor
gesetzt. Imposed-`card` versucht zuerst A6; passt der Inhalt dort auch bei der
Mindestgröße nicht, wird für A5 mit zurückgesetzter Skalierung neu gerechnet.
Passt der Inhalt auch bei A5 nicht, schlägt der Build fehl. Beim Fit bleibt
eine kleine Reserve für sichtbare Glyphen, damit der Text innerhalb der
jeweiligen Inhaltsfläche bleibt.

## Karten

### Explizite A5-/A6-Umgebungen

```latex
% a5cards: a5card und card sind gleichwertig
\begin{a5card}{A5-Titel} ... \end{a5card}
\BigCard{A5-Titel}{Inhalt}

% a6cards: a6card und card sind gleichwertig
\begin{a6card}{A6-Titel} ... \end{a6card}
\SmallCard{A6-Titel}{Inhalt}

% a5imposed: explizite Größen oder automatische Auswahl
\begin{a6card}{A6-Titel} ... \end{a6card}
\begin{a5card}{A5-Titel} ... \end{a5card}
\begin{card}{Automatisch} ... \end{card}

% a4imposed: A5-Seitenpaare aus A6- oder A5-Karten
\begin{a6card}{A6-Titel} ... \end{a6card}
\begin{a5card}{A5-Titel} ... \end{a5card}
```

`\BigCard` bezeichnet eine A5-Karte und `\SmallCard` eine A6-Karte. In
`a5imposed` passt `card` den Inhalt zuerst mit automatischer Skalierung auf
zwei A6-Seiten ein und verwendet bei Überlauf zwei volle A5-Seiten. Explizite
`\newpage`-Umbrüche bleiben dabei erhalten; übersteigt der Inhalt auch die
A5-Kapazität bei der Mindestgröße, schlägt der Build fehl. A5-Karten werden
sofort ausgegeben; eine unvollständige A6-Paar-Ausgabe bleibt zurückgestellt
und kann daher später im PDF erscheinen.

```latex
% Kurze Karte – passt auf Vorderseite, Rückseite bleibt leer
\begin{card}[WdZ. 567 \linebreak Wdz. 567]{Überschrift}
Karteninhalt – wenn lang, läuft er automatisch auf die Rückseite über.
\end{card}

% Karte mit explizitem Seitenwechsel
\begin{card}{Überschrift}
Vorderseite
\newpage
Rückseite
\end{card}

% Kurzform mit optionaler Referenz
\Card[WdZ. 567]{Überschrift}{Karteninhalt}
```

## Bildkarten

```latex
% A6- oder A5-Bildkarte mit Umgebung
\begin{a6picturecard}[Referenz]{Titel}{bild.jpg}
Vorderseitentext
\end{a6picturecard}
\begin{a5picturecard}[Referenz]{Titel}{bild.jpg}
Vorderseitentext
\end{a5picturecard}

% Layoutabhängige Bildkarte (A6 direkt, adaptive wählt A5)
\begin{picturecard}[Referenz]{Titel}{bild.jpg}
Vorderseitentext
\end{picturecard}

% Kurzformen mit optionalem Vorderseitentext
\SmallPictureCard[Referenz]{Titel}{bild.jpg}[Vorderseitentext]
\BigPictureCard[Referenz]{Titel}{bild.jpg}[Vorderseitentext]
\PictureCard[Referenz]{Titel}{bild.jpg}[Vorderseitentext]
```

Eine Bildkarte akzeptiert einen Dateinamen für das Bild, verwendet den Body
ausschließlich für die Vorderseitentexte und platziert das Bild auf der
Rückseite, proportional auf die größte Größe skaliert, die in den
Rückseiten-Inhaltsbereich passt, und in beiden Dimensionen zentriert.
Explizite Seitenumbrüche (`\newpage`) werden abgelehnt. Der Vorderseitentext
folgt der bestehenden Skalierung und Mindestgrößen-Fehlermeldung. Im
adaptiven imposed-Layout wählt `picturecard` direkt A5; in festen Layouts folgt
sie der jeweiligen `card`-Alias-Größe.

Die Signatur lautet `[ref]{titel}{bild-datei}` gefolgt vom Vorderseitentext-Body
für die Umgebungen. Die Kurzformen haben die Signatur
`[ref]{titel}{bild-datei}[vorderseitentext]`; das Vorderseitentext-Argument
ist optional und darf entfallen.

## Fehlerfall

- Mehr als 2 Seiten in `card` oder `\Card` → Kompilierungsfehler mit dokumentweit fortlaufendem Kartenindex ab 1 und Titel als nicht expandiertem Text. Zwei `\newpage` zählen auch bei leeren Bereichen oder am Kartenende; ein Umbruch nach natürlichem Überlauf auf die Rückseite verlangt ebenfalls eine dritte Seite.
- Ein bei einem solchen Fehler entstandenes PDF ist ungültig; sein Inhalt und sein Vorhandensein sind nicht zugesichert.
- Titel, die selbst bei effektiven 7 pt zu breit oder zu hoch sind → Kompilierungsfehler mit Kartenindex und Ursache
- Referenzen mit mehr als zwei Zeilen oder Überlauf → Kompilierungsfehler
- Eine Bildkarte mit explizitem `\newpage` im Vorderseitentext → Kompilierungsfehler "Picture card does not allow explicit page breaks"
- Eine Bildkarte, deren Vorderseitentext auch bei der Mindestschriftgröße nicht passt → Kompilierungsfehler "Picture card front cannot fit at minimum content font size"

## Aktuell implementiert

```latex
% Kurzform für eine einzeilige Karte
\Card{Titel}{Inhalt}

% Umgebung für mehrzeilige Karten
\begin{card}{Titel}
Karteninhalt
\end{card}

% Bildkarten (A6, A5 und layoutabhängig)
\begin{a6picturecard}[Referenz]{Titel}{bild.jpg}
Vorderseitentext
\end{a6picturecard}
\begin{a5picturecard}[Referenz]{Titel}{bild.jpg}
Vorderseitentext
\end{a5picturecard}
\begin{picturecard}[Referenz]{Titel}{bild.jpg}
Vorderseitentext
\end{picturecard}

% Bildkarten-Kurzformen
\SmallPictureCard[Referenz]{Titel}{bild.jpg}[Vorderseitentext]
\BigPictureCard[Referenz]{Titel}{bild.jpg}[Vorderseitentext]
\PictureCard[Referenz]{Titel}{bild.jpg}[Vorderseitentext]
```

`\Card[Referenz]{Titel}{Inhalt}` ist die Kurzform der `card`-Umgebung. Das optionale Argument kann bei beiden Formen entfallen; fehlende, leere, reine Leerraum- und `\relax`-Referenzen gelten als nicht gesetzt. Beide Schreibweisen unterstützen natürliche und explizite Seitenumbrüche. Eine Karte ohne Überlauf erzeugt genau zwei PDF-Seiten im gewählten Format (standardmäßig A6 quer); ihre Rückseite bleibt vollständig unbedruckt, auch vor der nächsten Karte und im Debug-Modus.

Referenzen erscheinen ausschließlich auf der eigenen Vorderseite im separaten, unskalierten 15 × 15 mm großen Bereich innerhalb des 5-mm-Rands. Sie verwenden 9 pt mit 11 pt Zeilenabstand und dürfen ein- oder zweizeilig sein: `WdZ. 567` sowie `WdZ. 567 \linebreak Wdz. 567` passen; automatischer Umbruch ist ebenfalls möglich. Mehr als zwei Zeilen oder horizontaler bzw. vertikaler Überlauf führen zu einem Kompilierungsfehler. Der Referenzbereich hat im Debug-Modus eine eigene Rahmenfarbe.

Der Titelbereich ist ohne Referenz 138 mm, mit Referenz 121 mm breit und 15 mm hoch; der Abstand zum Referenzbereich beträgt 2 mm. Titel bleiben einzeilig und werden pro Karte proportional so weit vergrößert oder verkleinert, wie es Breite und Höhe erlauben. Die Titelbasis ist unabhängig von der Dokumentgrundschrift 10 pt; die effektive Mindestgröße beträgt 7 pt, nach oben gibt es keine 10-pt-Grenze. Passt der Titel auch bei 7 pt nicht, folgt ein Kompilierungsfehler. Ein leerer Titel bleibt leer; die Titelanpassung skaliert Referenz und Body nicht mit, die Body-Skalierung ist unabhängig.

Der Body wird für die Größenversuche und die Ausgabe erneut gesetzt. Text,
mehrere Absätze, Formatierungen wie `\textbf`, Listen, `tabular` und direkt
eingebundene Grafiken sind automatisiert geprüft. Inline-`\verb` ist wegen
dieser Wiederholungen nicht unterstützt.

Mehrzeiliges `verbatim` wird nicht allgemein zugesagt. Als getesteter Workaround
kann Inhalt mit `fancyvrb` per `\SaveVerbatim` außerhalb und `\UseVerbatim`
innerhalb der Karte gespeichert werden. Da Skalierungsversuche den Body
wiederholt ausführen, können globale Seiteneffekte ebenfalls mehrfach
auftreten. Floats (`figure`/`table`), `\footnote` und `\marginpar` werden nicht
unterstützt; sie können verloren gehen oder mit `Float(s) lost` fehlschlagen.
