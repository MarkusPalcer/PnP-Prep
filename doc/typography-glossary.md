# Typography & Glyph Metrics Glossary

This glossary defines the typesetting nomenclature used across the pnpprep / pnpcards project,
its requirements documents, tests, agents, and skills. It exists so that discussions about
vertical text alignment, title placement, and glyph fitting use consistent, precise language.

## Core terms

### Baseline
The theoretical horizontal line upon which the bottom of most letters rest.
Think of it as the line on ruled paper. Glyphs are positioned relative to the baseline;
some parts of a glyph sit on it, some above it, and some (descenders) below it.
In TeX, a box's reference point sits on the baseline of its first line.

### X-height
The height of the lowercase letter `x`, i.e. the height of typical flat lowercase
letters (a, c, e, m, n, o, r, s, u, v, w, x, z) measured from the baseline.
It indicates how tall or short the type appears at a given point size.

### Cap height
The height of flat-topped capital letters (H, M, I, T) measured from the baseline
to the top of the character. Rounded capitals (S, A, O) may overshoot the cap height
slightly for optical compensation.

### Ascender
The upward stroke of certain lowercase letters (b, d, h, k, l, t) that extends
above the x-height and usually above the cap height.

### Descender
The downward stroke of certain lowercase letters (g, j, p, q, y) — and sometimes
uppercase J and Q — that extends below the baseline.

### Overshoot
The small amount by which round (o, c) or pointed (A, V) letters extend past the
baseline or cap height so they appear to be the same size as flat letters.
For example, `o` dips slightly below the baseline that `x` sits on.

### Stem
The main vertical or diagonal stroke of a letter (the upright of l, d, H).

### Bowl
A curved stroke enclosing a space (the round part of b, d, p, o).

### Counter
The space inside a letter, closed (o) or open (c).

### Aperture
The opening of a partly enclosed counter (the gap in c, e, a).

### Arm
A horizontal or upward stroke free at one end (the top of T, upper strokes of E and K).

### Crossbar
A horizontal stroke that goes across a letter (A, e, f, H, t).

### Serif
A small line or stroke attached to the end of a larger stroke in a letter.

### Sans serif
A typeface without serifs.

### Glyph
The specific graphical representation of a character. A character is the abstract
unit (code point); a glyph is what is actually drawn.

### Font metrics / vertical font metrics
The reference measurements of a font that govern how text is assembled vertically:
ascender height, descender depth, x-height, cap height, and line gap. These use a
baseline-based coordinate system (baseline is y = 0).

### Ascender height
The distance from the baseline to the top of the tallest glyphs in the font.

### Descent
The distance below the baseline to the bottom of the font's deepest descender.
(The FontLab convention treats this as a negative value below the baseline.)

### Bounding box / bounding rectangle
The rectangle that tightly encloses the visible parts of a glyph.

### Leading
The vertical distance between consecutive baselines (equivalent to line-height).
The distance between one baseline and the next.

### Meanline
The top of the x-height; the line that flat lowercase letters reach.

## TeX / LaTeX box model terms

### \vbox
A TeX vertical box whose reference point is at the top. Content stacks downward
from the reference point.

### \vtop
A TeX vertical box aligned at its top edge with respect to the surrounding context.

### \vcenter
A TeX primitive that centers a box vertically with respect to the surrounding
formula axis / baseline.

### minipage / parbox alignment
The optional alignment argument `c` (center, default), `t` (top), or `b` (bottom)
states how the box aligns with respect to its surrounding context.
Implemented internally with \vcenter, \vtop, and \vbox respectively.

### \raisebox
Raises or lowers text by a rigid distance. Can also override the box's height and
depth. Negative distance lowers the text. Cannot be used in vertical mode.

### \strut
A zero-width box that forces a consistent line height and depth so that all lines
in a paragraph share the same baseline spacing.

### \topskip
The distance from the top of the page to the baseline of the first line of text.
Setting `\topskip=0pt` removes the automatic push-down of the first baseline.

### \prevdepth
The depth of the previous line of text; used when joining boxes to avoid double
spacing between descenders of one line and ascenders of the next.

### fil / fill
Infinite stretchability units. `\vfil` has one "mile" of stretchability;
`\vfill` has a trillion miles. When both are present, `\vfill` wins and
`\vfil` does not stretch.

## Title-area specific terms

### Title area
The fixed-height container reserved at the top of a card front for the title text.
In pnpcards this is 15 mm tall, starting 5 mm below the top page border.

### Title box
The actual box containing the typeset title text. Its height depends on the font
size and on any scaling applied to make the title fit. It is placed inside the
title area.

### Ascender overhead
The portion of a title that sits above the "regular" visual bulk of the text
(cap height / x-height): dot of `i`, crossbar/top of `t`, top of ascenders
(b, d, h, k, l). Must be heeded when upscaling so nothing breaches the top of
the title area.

### Descender overhead
The portion of a title that drops below the baseline: descenders of g, j, p, q, y
and optical overshoot of round letters (o). Must be heeded so nothing breaches
the bottom of the title area.

## Related terminology used elsewhere

- **Bounding rectangle**: synonymous with bounding box; used by HexaPDF text extraction
  to describe the extents of a text line.
- **Boundary**: the LatexTesting project's term for a rectangular region (left, top,
  right, bottom) used in layout assertions.

## Contributing new terms

When you introduce or use a new typesetting or typesetting-related term in code,
tests, requirements, agents, or skills, add it to this glossary in the
appropriate section (core terms, TeX box model terms, title-area terms, or
related terminology). Use the precise, standard typesetting nomenclature defined
here rather than informal descriptions.
