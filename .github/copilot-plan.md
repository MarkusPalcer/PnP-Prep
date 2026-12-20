# Picture-card implementation plan

## Problem and approach

Add picture-card variants of the existing `a6card`, `a5card`, and `card`
interfaces. A picture card accepts an image filename, uses its body for
front-side text only, and places the image on the back, scaled proportionally
to the largest size that fits the back content area and centered in both
dimensions. Explicit page breaks are rejected. Front text follows the
existing scaling and minimum-size error behavior. In adaptive imposed layouts,
`picturecard` selects A5 directly; in fixed-size layouts it follows the
existing `card` alias size.

Expose `a6picturecard`, `a5picturecard`, and `picturecard` environments with
signature `[ref]{title}{image-file}` followed by the front-text body. Add
`\SmallPictureCard`, `\BigPictureCard`, and `\PictureCard` shortcuts with
signature `[ref]{title}{image-file}[front-text]`; the shortcut front-text
argument is optional.

## Todos

1. Add focused LaTeX fixtures and tests for the public environments and
   shortcuts, page-count/explicit-break behavior, image fit/aspect-ratio/
   centering, and A5 selection for adaptive picture cards.
2. Extend the shared `pnpcards` core and public environment/shortcut APIs to
   render one scaled front-text page and a centered, aspect-preserving image
   back, enforcing the one-page contract and layout-specific sizing.
3. Update durable `pnpcards` knowledge-base documentation and the project
   bridge to describe the API and behavior.
4. Run the focused fixture(s) and relevant checks; address failures before
   considering the feature complete.

## Notes and considerations

- Follow the repository's TDD and Red-Green-Refactor guidance.
- Reuse `graphicx` and existing front content scaling, sizing, title/reference,
  and card output machinery where practical.
- Image placement must remain within the back content area, regardless of
  image aspect ratio, and be centered horizontally and vertically.
- Do not allow normal card splitting or adaptive A6-to-A5 fallback to turn
  picture-card front text into a second text page.
