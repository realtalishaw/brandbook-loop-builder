# Imagegen Asset Plan Spec

Use this file for asset planning and mockup generation.

## Core rule

Do not generate mockups until `{{PACKET_DIR}}/asset-plan.md` exists.

The plan must identify:

- every required brandbook page;
- every image asset needed by that page;
- which assets are existing PNG/JPG files;
- which assets are generated with imagegen;
- output path, prompt, references, and verification method for each mockup.

Every application mockup must use built-in imagegen, including browser/favicon, social profile, device, product, environment, apparel, and merchandise scenes. HTML/CSS is allowed only for brandbook page source and non-mockup token/UI specimens. Browser/favicon mockup families require separate light and dark generated images unless the user explicitly changes that requirement.

Before prompting a mockup, inspect the matching application page (11–17) under the installed skill's `references/mayven-layout/pages/` directory. The example controls composition and application recognition only; replace all branding, copy, colors, and subject matter with the user's brand.

## Mockup QA gate

For every application mockup, prefer a complete imagegen-generated mockup first: environment or interface context, object/device, brand layer, logo, and any required visible copy in one pass.

Accept only if it is roughly 95% accurate on logo/icon fidelity, spelling, physical integration, palette compliance, and absence of unrelated marks or watermarks.

If the complete imagegen pass fails, try one targeted imagegen iteration before deterministic local compositing. Use exact compositing only as fallback or finishing pass.

## Raster-only mockups

All finished mockups must be ImageGen-created raster images. Do not create HTML/CSS, SVG, canvas, or deterministic UI mockups.

## Platform recognition gate

- Browser/favicon must include recognizable browser chrome, a visible favicon and tab title, navigation controls, and separate light and dark treatments.
- Twitter/X must use a recognizable X profile structure with avatar, name, handle, bio, and platform-specific profile hierarchy. Its two-phone presentation must pair a light-mode profile/avatar treatment with a dark-mode profile/avatar treatment, reversing the icon for contrast.
- LinkedIn must use a recognizable LinkedIn company/profile or experience structure with professional navigation/search, company identity, and professional information hierarchy.
- Never reuse one generic phone/profile layout for Twitter/X and LinkedIn. If the two mockups share the same composition, LinkedIn fails automatically.

## Prompt scaffold

```text
Use case: product-mockup
Asset type: <business card / billboard / light browser / dark browser / social profile / t-shirt / merch / phone mockup>
Primary request: Create a premium {{BRAND_NAME}} brand mockup for <asset>.
Input images: Image 1: logo reference; Image 2: icon reference; Image 3: palette/style reference if available.
Scene/backdrop: <specific setting>
Subject: <object/surface carrying brand logo>
Style/medium: photorealistic product mockup
Composition/framing: clean brandbook-ready composition with generous whitespace
Lighting/mood: polished, premium, brand-appropriate
Color palette: <approved hex values only for brand elements>
Text (verbatim): "<only exact text if needed>"
Constraints: preserve the logo shape; no redesign; no unrelated brand colors; no watermark; no extra logos
Avoid: distorted logo, illegible text, gradients inside the logo, shadows added to logo artwork
```

## Visual verification

A mockup passes only if logo/icon is recognizable, palette is compliant, text is legible, no watermarks or unrelated logos appear, and the image fits the brand tone.

For browser/favicon QA, verify both light and dark outputs, favicon presence in the tab, brand lockup in the page chrome/content, no copied reference-brand names, and no unrelated branding. For social QA, verify the complete profile/device scene was generated with imagegen, the platform is recognizable from layout alone, Twitter/X and LinkedIn use different platform-specific structures, the X pair demonstrates distinct light/dark icon treatments, and neither implies live account availability or invented metrics.
