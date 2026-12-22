# Brandbook Loop Builder

Turn an existing logo, icon and color palette into a **19-page brand guide** with Codex. The same workflow produced the Explore Nearby brand kit.

## Install with [skills.sh](https://skills.sh/docs/cli)

Run this command from your project folder with Node.js and Git installed.

```sh
npx skills add realtalishaw/brandbook-loop-builder
```

Select Codex and choose whether to install for this project or all your projects. To install directly into the current project for Codex, use the following command.

```sh
npx skills add realtalishaw/brandbook-loop-builder --agent codex --project -y
```

If you downloaded the repository, `sh install.sh` runs the same installer against the GitHub package. It accepts the same flags, including `--list` to preview the skill.

Start a fresh Codex session in your project. The workflow uses built-in image generation for mockups and local tools for PDF export and review.

## Try it

Put your logo, standalone icon and approved color values in a folder called `Brand`. Add any typefaces and usage rules you already have. Then ask Codex to do the following.

> Use $brandbook-loop-builder to create a 19-page brand guide from the files in Brand/. Keep my logo and colors intact. Show me the mockup plan before generating images.

The skill keeps a task list in `Brand/brandbook-loop/` and works through one task at a time by default. To resume, ask Codex to continue from the next pending task in that folder.

## What you get

The finished `Brand/brandbook-packet/` includes the PDF, page previews, editable source, design tokens, mockups, verification notes and a `DESIGN.md` file for future design and development work.

| Pages | Contents |
| --- | --- |
| 1–5 | Light and dark covers, contents, logo placement and common mistakes |
| 6–10 | Color palette, shades, button states, interface elements and contrast checks |
| 11–17 | Business cards, billboard, browser tabs, X, LinkedIn, apparel and merchandise |
| 18–19 | Type hierarchy and examples of typography mistakes |

See the [sample layouts](skills/brandbook-loop-builder/references/mayven-layout/pages/contact-sheet.png) and [full workflow](skills/brandbook-loop-builder/SKILL.md). The Mayven pages guide spacing and composition. The skill uses your artwork and copy for the finished guide.

Created by [Talisha White](https://github.com/realtalishaw).
