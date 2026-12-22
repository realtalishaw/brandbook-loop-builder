# Brandbook production reference

Use this reference when creating or running a brandbook loop.

## Inputs

Minimum required inputs:

- Brand name.
- Existing logo/wordmark file.
- Existing icon/mark/favicon file.
- Approved color palette source with hex values.
- Output folder.

Useful optional inputs:

- Existing website or app screenshots.
- Existing social profile/browser/favicon mockups.
- Typography preferences or font sources.
- Example brandbooks or inspiration images.
- Disallowed colors, layouts, and logo treatments.

## Default visual authority

Before page planning or ImageGen prompting, read `mayven-layout/reference-map.md`, inspect `mayven-layout/pages/contact-sheet.png`, and inspect the mapped full-resolution page. Use the Mayven packet as the default authority for page geometry, hierarchy, whitespace, and content density—not for brand identity or copy.

Default canvas is US Letter landscape, `11in × 8.5in`. Use a restrained white-page system after the first two logo covers: thin top rule, small uppercase kicker, compact bold sans headline, optional concise support copy, generous whitespace, and a simple footer. Application pages place a compact title block above one dominant raster mockup. Do not invent a different editorial composition when the mapped reference already establishes the layout.

## Loop task sequence

Use or adapt this default task sequence:

1. Audit source assets and lock palette.
2. Create asset and imagegen plan.
3. Create business card mockup.
4. Create billboard mockup.
5. Create light and dark favicon/browser mockups.
6. Create Twitter/X mockup.
7. Create LinkedIn mockup.
8. Create T-shirt mockup.
9. Create merchandise mockup.
10. Create 19-page brandbook source.
11. Compute WCAG matrix.
12. Render PDF and page previews.
13. Write `DESIGN.md`.
14. Final packet verification and handoff.

For smaller brandbooks, combine mockup tasks only if the user explicitly wants batching. The safer default is one mockup family per task.

## Page requirements

Default PDF pages:

1. Logo on dark background: reversed logo centered on dark brand surface.
2. Logo on light background: primary color logo centered on white/cloud/light surface.
3. Table of contents: group Identity, Color/UI, Applications, Typography.
4. Logo usage: white/light, dark, and photo background examples.
5. What to avoid: vertical layout, illegible backgrounds, rotation, gradients, stretching, strokes, shadows, unapproved recolors. Do not forbid text-only wordmark use unless the brand explicitly disallows it.
6. Primary colors: approved base, dark/ink, white/neutral tokens.
7. Secondary colors: derived shade/tint scale with labels and hex values.
8. Buttons and links: primary, secondary, text link, default and hover/focus states, radius.
9. Brand elements and guidelines: badges, callouts, header blocks, tooltips, small UI markers.
10. Colors compliance matrix: WCAG AA contrast ratios for palette combinations.
11. Business card mockup.
12. Billboard mockup.
13. Favicon/browser mockups: separate light and dark ImageGen raster scenes.
14. Twitter/X mockup.
15. LinkedIn mockup.
16. T-shirt mockup.
17. Merchandise mockup.
18. Typography: real fonts and intended hierarchy.
19. Typography what to avoid: line-height, tracking, low contrast, overusing decorative/display faces.

## Asset plan requirements

Before generating mockups, create `brandbook-packet/asset-plan.md` with:

- one row per page;
- required existing assets;
- required generated assets;
- output path for every mockup;
- method: built-in imagegen or existing raster source asset;
- prompt or screenshot plan;
- visual verification criteria.

## Mockup QA gate

For every application mockup, generate the whole mockup first with built-in imagegen: scene, object or interface context, brand layer, logo, and any visible copy. Inspect the image directly.

Accept only if it is roughly 95% accurate on:

- logo/icon fidelity;
- spelling and legibility;
- physical integration of the brand layer;
- approved palette use;
- absence of unrelated logos, watermarks, and fake brands;
- brand tone.
- platform recognition where the application has a standardized interface.

If it fails, try one targeted imagegen retry. Use exact local compositing only as a fallback or finishing pass, and integrate it with perspective, texture, lighting, and opacity.

Use built-in imagegen for every mockup family, including:

- business card;
- billboard;
- paired light and dark browser/favicon scenes;
- Twitter/X, LinkedIn, and other social profile scenes;
- phone, tablet, desktop, and other device contexts;
- T-shirt;
- merchandise.

For standardized application assets, inspect the matching Mayven example before prompting and enforce these separate structures:

- Browser/favicon: realistic browser chrome, visible tab favicon and title, navigation controls, and separate light and dark outputs.
- Twitter/X: recognizable X profile hierarchy with avatar, name, handle, bio, and profile-specific controls or metadata. Always show paired light and dark treatments: one dark or primary-colored icon on a light avatar surface, and one light or high-contrast icon on a dark brand surface.
- LinkedIn: recognizable LinkedIn company/profile or experience hierarchy with professional navigation/search, company identity, and professional information structure.

A LinkedIn mockup fails if it is merely the Twitter/X composition with different text. Each platform must be identifiable from layout alone. A Twitter/X mockup fails if both phones repeat the same light/dark icon or interface treatment.

Use HTML/CSS only for:

- the brandbook page source and print layout;
- non-mockup UI/token specimens that are part of a brandbook page, such as buttons, links, WCAG tables, and typography scales.

Never use HTML/CSS, SVG, canvas, or deterministic UI rendering to create an application mockup asset. Browser/favicon mockup families require separate light and dark ImageGen outputs unless the user explicitly changes that requirement. Never create SVG mockups unless the user explicitly changes the rule.

## Palette and WCAG

- Use only approved brand colors for designed UI/brand elements.
- Compute derived shades with a documented method such as OKLab interpolation or a named token scale.
- Include a WCAG matrix for text/background pairings.
- Use normal-text AA threshold 4.5:1 and large-text AA threshold 3.0:1.
- Do not trust visual contrast alone; calculate ratios and save the JSON.

## Typography

Use real font files or web fonts when possible. Do not use generic fallback-only typography unless the user asks for a rough draft.

Document:

- display/hero family;
- UI/body family;
- fallback stack;
- local font files or source;
- scale for headings, leads, body, captions, labels, and numbers;
- what not to do.

The logo artwork is not a paragraph or headline font unless the brand explicitly provides it as a typeface.

## PDF verification

A final brandbook is complete only when:

- final PDF exists and has the expected page count;
- source page previews exist;
- PDF-rendered previews exist;
- important pages have been visually inspected from the PDF-rendered previews;
- all local image references resolve;
- all mockup files exist and are non-zero;
- token JSON/CSS exists;
- `DESIGN.md` matches the PDF;
- `audit.json` or equivalent final audit evidence is saved;
- loop `tasks.json` and `progress.txt` record verification.
- a side-by-side page mapping or equivalent visual audit confirms each page follows its mapped Mayven hierarchy, geometry, whitespace, and density.

Recommended final audit checks:

- PDF page count.
- HTML/source page count.
- missing image references.
- preview counts.
- mockup dimensions and file sizes.
- font files present.
- forbidden colors or copied reference-brand names absent.
- final requested assets are referenced.
