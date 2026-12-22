---
name: brandbook-loop-builder
description: Create a reusable loop-backed brandbook generation workflow and brandbook packet from existing brand inputs. Use when the user asks to make a brandbook, brand guide, brand kit packet, identity PDF, design-system guide, logo-usage guide, or mockup-heavy brandbook and already has, or can point to, a logo, icon/mark, and color palette. Also use when the user wants the brandbook process turned into an autonomous GOAL.md/tasks.json loop.
---

# Brandbook Loop Builder

Create a loop package that produces a polished brandbook packet from existing brand assets. The skill assumes the user already has a logo, icon/mark, and color palette; if any are missing, stop and ask for them or locate them in the workspace before creating the loop.

## Output shape

Default deliverables:

- `<brand-folder>/brandbook-loop/` with `GOAL.md`, `tasks.json`, `progress.txt`, `FIRST_START.md`, `SUBTASKS.md`, and task-specific `spec/*.md`.
- `<brand-folder>/brandbook-packet/` with final PDF, `DESIGN.md`, source files, page previews, mockups, tokens, audit evidence, and references.

Default page set:

1. Logo on dark background
2. Logo on light background
3. Table of contents
4. Logo usage
5. What to avoid
6. Primary colors
7. Secondary colors
8. Buttons and links
9. Brand elements and guidelines
10. WCAG color compliance matrix
11. Business card mockup
12. Billboard mockup
13. Favicon/browser mockups
14. Twitter/X mockup
15. LinkedIn mockup
16. T-shirt mockup
17. Merchandise mockup
18. Typography
19. Typography what to avoid

Adapt the outline if the user specifies a different one.

## Workflow

1. Confirm or discover the brand inputs:
   - brand name and one-sentence positioning;
   - primary logo/wordmark;
   - icon/mark/favicon source;
   - approved color palette and any disallowed colors;
   - typography preferences, if known;
   - output folder.
2. Inspect the default Mayven layout system before planning pages or mockups.
   - Read `references/mayven-layout/reference-map.md`.
   - Inspect `references/mayven-layout/pages/contact-sheet.png` and the corresponding full-resolution page before designing each page.
   - Inspect the matching application page (11–17) under `references/mayven-layout/pages/` before prompting an application mockup.
   - Treat Mayven as composition authority only. Translate the layout into the user's brand; never copy Mayven branding, copy, colors, or travel/cruise imagery.
3. Create the loop package before generating the full brandbook.
   - Copy `assets/loop-package/` into the chosen `brandbook-loop/` directory.
   - Replace placeholders such as `{{BRAND_NAME}}`, `{{BRAND_FOLDER}}`, `{{PACKET_DIR}}`, `{{ISO_CREATED_AT}}`, and `{{PALETTE_RULE}}`.
   - Customize `tasks.json` and `spec/*.md` for the requested page outline and assets.
4. Create `brandbook-packet/asset-plan.md` as an early task before any mockup generation.
5. Generate mockups one family at a time.
   - Use the built-in `imagegen` workflow for every application mockup, including browser/favicon, social profile, device, product, environment, apparel, and merchandise scenes.
   - Generate browser/favicon mockups as separate light and dark raster images using supplied brand assets and visual references.
   - Use HTML/CSS only for the brandbook page source itself; never use HTML/CSS to create a mockup asset.
   - Do not create SVG mockups.
   - Platform-standard assets must remain recognizable from composition alone: browser/favicon must look like browser chrome, Twitter/X must look like an X profile, and LinkedIn must use LinkedIn-specific company/profile or experience structure.
   - Twitter/X mockups require a paired light/dark presentation: one light-mode profile/avatar treatment and one dark-mode profile/avatar treatment with the icon reversed for clear contrast.
   - Never reuse one generic social/device composition for both Twitter/X and LinkedIn.
6. Use the mockup QA gate from `references/brandbook-production.md`.
7. Build the brandbook source on a US Letter landscape canvas, render the PDF, render the PDF back to page images, inspect the important pages, and write `DESIGN.md`.
8. Create a brand-to-Mayven side-by-side page comparison or equivalent audit and correct hierarchy, geometry, whitespace, density, and application recognition before completion.
9. Complete the loop only after final audit evidence is saved.

## Required references

Read `references/brandbook-production.md` and `references/mayven-layout/reference-map.md` before writing the loop specs or accepting final output. They contain the reusable production rules, page details, visual composition authority, mockup QA gate, typography guidance, and verification checklist.

Use the files in `assets/loop-package/` as templates. They are intentionally generic and must be adapted to the user's brand paths and palette.

## Hard rules

- Do not proceed without existing logo, icon/mark, and palette sources.
- Do not invent brand colors. Derive secondary shades from approved palette anchors and document the method.
- Do not redesign the logo or icon unless the user explicitly asks.
- Generate every application mockup with built-in `imagegen`; do not substitute HTML/CSS, SVG, or canvas-rendered mockup imagery.
- Browser/favicon mockup families require both light and dark generated images unless the user explicitly changes that requirement.
- Use US Letter landscape (`11in × 8.5in`) as the default brandbook canvas and follow the mapped Mayven page composition unless the user explicitly supplies another layout system.
- Do not treat visual polish as a substitute for reference fidelity. Every page must pass a direct hierarchy, geometry, whitespace, and density comparison against its mapped reference.
- Do not reuse a generic social mockup across platforms. Twitter/X and LinkedIn must be structurally recognizable as different products.
- Do not repeat the same avatar/interface treatment on both Twitter/X phones. The pair must demonstrate approved light and dark icon use.
- Do not mark a brandbook complete until the exported PDF has been rendered back to images and visually checked.
- Keep loop state durable: update `tasks.json`, append to `progress.txt`, and save audit evidence.
- If a mockup brand layer looks pasted on or inaccurate, retry the whole imagegen mockup before falling back to exact compositing.
