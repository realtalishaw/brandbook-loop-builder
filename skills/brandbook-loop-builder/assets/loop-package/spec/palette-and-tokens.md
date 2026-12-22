# Palette And Tokens Spec

Use this file for palette, token, and WCAG work.

## Palette

Document:

- primary brand color;
- dark/ink color;
- white/light neutrals;
- approved secondary colors or derived shade scale;
- disallowed colors;
- shade derivation method.

Do not invent new colors. If a useful shade is needed, derive it from approved anchors and record the method.

## Tokens

Create JSON and CSS token files for:

- colors;
- typography;
- button radius;
- card radius;
- badge radius;
- focus ring;
- primary/secondary/link states.

## WCAG

Compute contrast ratios for all useful text/background palette pairings.

Use:

- normal text AA: 4.5:1;
- large text AA: 3.0:1.

Save raw contrast data under `{{PACKET_DIR}}/tokens/` and show a readable matrix in the PDF.
