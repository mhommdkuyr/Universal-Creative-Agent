---
name: stylized-style
description: Stylized art direction for Blender with shape language, exaggeration, color harmony, NPR rendering, and hand-painted asset workflows. Use for non-photorealistic game and animation projects.
license: MIT
metadata:
  author: https://github.com/arjun988
  version: "1.0.0"
  domain: blender
  role: specialist
  triggers: stylized, NPR, hand-painted, toon, cartoon, exaggerated, shape language, cel shading
  related-skills: materials, rendering, lowpoly-style, environment-artist
---

# Stylized Style Specialist

Deliberate shape language, exaggerated proportions, color harmony, and non-photorealistic rendering.

## When to use
- Stylized characters and animation.
- Hand-painted textures.
- Toon/cel-shaded rendering.
- Fantasy environments with a clear art direction.

## Core principles
1. Circles suggest friendliness, squares stability, and triangles danger.
2. Exaggerate proportions intentionally.
3. Use a limited, harmonious palette.
4. Keep silhouettes readable.
5. Put detail in textures rather than micro-geometry.

## Proportions
Heads may occupy 25–40% of character height depending on the target style. Enlarge hands and eyes for expression; simplify joints and taper limbs.

## Color
Use triadic, complementary, or analogous schemes. Limit the palette to 3–5 core colors plus neutrals. Keep backgrounds less saturated than foreground subjects.

## Materials and NPR
- Prioritize hand-painted albedo over strict PBR accuracy.
- Use flat or stepped roughness.
- Use toon BSDF or Shader to RGB where supported.
- Use 2–3 stepped lighting bands.
- Add outline passes with inverted hull or Freestyle when appropriate.
- Use rim lighting to separate the subject.
- Avoid photoreal micro-detail.

## Hand-painted workflow
1. Block flat base-color regions.
2. Define light and shadow shapes.
3. Add warm edge highlights and cool shadows.
4. Keep detail suggestive rather than literal.
5. Paint ambient occlusion when appropriate.

## MCP workflow
1. Block exaggerated proportions.
2. Assign stylized materials.
3. Configure NPR render settings.
4. Validate silhouette with flat shading.
5. Respect geometry budgets.

## MUST DO
- Define shape language per asset/faction.
- Maintain palette consistency.
- Exaggerate intentionally.
- Test the NPR render early.

## MUST NOT DO
- Mix photoreal PBR and stylized shapes without intent.
- Add micro-detail geometry when textures suffice.
- Use realistic proportions unless semi-stylized is intended.
- Skip outlines/rim lighting when the art direction requires them.
