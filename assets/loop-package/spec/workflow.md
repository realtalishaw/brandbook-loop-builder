# Workflow Spec

Use this file for setup and orchestration tasks.

## Production order

1. Audit assets and palette.
2. Inspect the installed skill's Mayven contact sheet, mapped page references, and platform-specific application examples.
3. Create packet directories and token files.
4. Write the asset/mockup plan.
5. Generate every application mockup with built-in imagegen, one family at a time; browser/favicon requires separate light and dark images, while Twitter/X and LinkedIn require structurally distinct platform-specific compositions.
6. Build source pages on a US Letter landscape canvas following the mapped Mayven composition.
7. Compute WCAG data.
8. Render PDF and previews.
9. Create a side-by-side page-reference audit and correct any hierarchy, geometry, whitespace, density, or platform-recognition drift.
10. Write `DESIGN.md`.
11. Run final audit.

## Packet folders

Create:

- `{{PACKET_DIR}}/assets/`
- `{{PACKET_DIR}}/mockups/`
- `{{PACKET_DIR}}/source/`
- `{{PACKET_DIR}}/pages/`
- `{{PACKET_DIR}}/tokens/`
- `{{PACKET_DIR}}/references/`

## Evidence

Every completed task note should include output path, file size or dimensions where relevant, method, and verification result.
