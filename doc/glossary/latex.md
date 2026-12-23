# LaTeX / TeX box model glossary

This file collects the TeX / LaTeX box-model terms used in the pnpprep / pnpcards project.
Each term is defined inline. For typesetting terminology (baseline, x-height, ascender,
descender, etc.) see the individual files in `doc/glossary/typography/`.

## \vbox

A TeX vertical box whose reference point is at the top. Content stacks downward
from the reference point.

## \vtop

A TeX vertical box aligned at its top edge with respect to the surrounding context.

## \vcenter

A TeX primitive that centers a box vertically with respect to the surrounding
formula axis / baseline.

## minipage / parbox alignment

The optional alignment argument `c` (center, default), `t` (top), or `b` (bottom)
states how the box aligns with respect to its surrounding context.
Implemented internally with \vcenter, \vtop, and \vbox respectively.

## \raisebox

Raises or lowers text by a rigid distance. Can also override the box's height and
depth. Negative distance lowers the text. Cannot be used in vertical mode.

## \strut

A zero-width box that forces a consistent line height and depth so that all lines
in a paragraph share the same baseline spacing.

## \topskip

The distance from the top of the page to the baseline of the first line of text.
Setting `\topskip=0pt` removes the automatic push-down of the first baseline.

## \prevdepth

The depth of the previous line of text; used when joining boxes to avoid double
spacing between descenders of one line and ascenders of the next.

## fil / fill

Infinite stretchability units. `\vfil` has one "mile" of stretchability;
`\vfill` has a trillion miles. When both are present, `\vfill` wins and
`\vfil` does not stretch.

## Bounding rectangle

Synonymous with bounding box; used by HexaPDF text extraction to describe the
extents of a text line.

## Boundary

The LatexTesting project's term for a rectangular region (left, top, right,
bottom) used in layout assertions.
