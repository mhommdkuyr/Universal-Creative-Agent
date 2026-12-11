---
name: retopology
description: Production retopology for animation-ready, low-poly, quad-dominant meshes with proper edge loops and efficient polygon flow. Use after sculpting or high-poly modeling before rigging and UV work in Blender via MCP.
license: MIT
metadata:
  author: https://github.com/arjun988
  version: "1.0.0"
  domain: blender
  role: specialist
  triggers: retopo, retopology, edge loop, quad, topology, animation ready, poly reduction, remesh
  related-skills: character-artist, creature-artist, sculpting, uv-workflow
---

# Retopology

Clean, purposeful topology for deformation, UVs, and performance. Quad-dominant and animation-ready.

## When to use
- After sculpting high-poly characters/creatures.
- Before rigging deforming meshes.
- To reduce polygons while preserving silhouette.
- To repair topology from booleans or scans.

## Workflow
High-Poly Reference → Guide Setup → Block Retopo → Loop Refinement → Pole Placement → Triangle Cleanup → Validation → UV Handoff.

## Methods
| Method | Best for |
|---|---|
| Manual Poly Build | Hero characters |
| Shrinkwrap retopo | Organic forms |
| Quad Remesh | Fast blockout, followed by cleanup |
| Instant Meshes | Background assets |
| Symmetry retopo | Bilateral characters |

Production default: manual with shrinkwrap for hero assets; Quad Remesh plus cleanup for background assets.

## Edge-loop rules
- Follow muscle and deformation direction.
- Maintain even edge length in deformation zones.
- Redirect poles away from mouth and eye corners.
- Hide poles at back of head, armpits, and groin.
- Keep n-gons off deforming surfaces.

## Triangle policy
Triangles are acceptable on static, non-deforming meshes. Convert them to quads on faces, joints, and fingers. Hidden triangles may be acceptable under hair or inside the mouth.

## Shrinkwrap setup
1. Hide a duplicate of the high-poly reference from rendering.
2. Create the retopo mesh with Poly Build/manual extrusion.
3. Add Shrinkwrap targeting the high-poly.
4. Enable face snapping/project as needed.
5. Validate distance and intersections.

## Validation
- Quad-dominant deformation areas.
- Loops support planned rig joints and facial expressions.
- No non-manifold geometry.
- Silhouette matches the high-poly reference.
- Polygon budget is met.
- Poles are placed in acceptable locations.
- Mesh is watertight when required.

## MUST DO
Retopo before rigging deforming meshes; preserve silhouette; plan facial loops; enforce polygon budgets; validate before UV work.

## MUST NOT DO
Do not ship auto-retopo hero assets without manual cleanup. Do not leave n-gons on deformation surfaces or retopo without knowing rig requirements.
