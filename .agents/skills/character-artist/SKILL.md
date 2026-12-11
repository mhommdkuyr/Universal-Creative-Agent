---
name: character-artist
description: AAA character modeling for human anatomy, stylization, facial topology, clothing, hair, and animation-ready meshes. Use for game characters, facial expressions, and production character assets in Blender via MCP.
license: MIT
metadata:
  author: https://github.com/arjun988
  version: "1.0.0"
  domain: blender
  role: specialist
  triggers: character, human, anatomy, face, facial, clothing, hair, body, edge loop, expression, portrait
  related-skills: sculpting, retopology, rigging, uv-workflow, materials
---

# Character Artist

Production character modeling with animation-ready topology.

## Workflow
Reference → Proportion Blockout → Body Forms → Limb Connection → Facial Features → Edge Loop Planning → Detail Pass → Clothing → UV Handoff → Rig Handoff.

## Proportions
| Type | Head Units |
|---|---:|
| Realistic adult | 7.5–8 |
| Stylized | 4–6 |
| Heroic | 8–9 |

Always block proportions before detail.

## Edge-loop strategy
- Eyes: concentric loops for blink/expression.
- Mouth: at least 3 loops for lip deformation.
- Jaw: loop following jaw line for open/close.
- Shoulders: deltoid loop for arm raise.
- Elbows/knees: 3-loop pinching pattern.
- Hips: loop for leg spread.

## Facial structure
Recess the eye socket and define the brow ridge. Keep the nose bridge proportionate, use an enclosed nostril loop, and keep ears aligned from brow to nose base.

## Clothing
1. Model the body first.
2. Duplicate body faces for the clothing base.
3. Solidify/extrude for cloth thickness.
4. Keep clothing/accessories as separate meshes.
5. Transfer weights from the body during rigging.

## Hair
Use hair cards for game-realistic work, curves for cinematic strands, solid stylized meshes for cartoon looks, or sculpted forms for hero bakes.

## Animation-ready requirements
- Quad-dominant topology on deformation zones.
- No poles on primary deformation areas.
- Even edge length around face, neck, and joints.
- Separate swappable parts where useful.

## MUST DO
- Establish proportions before facial detail.
- Plan loops for intended deformations.
- Separate clothing and accessories.
- Match the stylization direction.
- Validate topology before rigging.

## MUST NOT DO
- Put triangles on primary deformation surfaces.
- Place poles at mouth corners or inner eye corners.
- Combine body and hard-surface armor into one mesh.
- Skip reference for facial likeness work.
- Over-poly the face before LOD planning.
