---
name: blender-sculpting
description: Sculpting in Blender 5.3 - base-to-detail workflow, voxel remesh, dyntopo, multires, 5.x brush types, masks/face sets, symmetry, and sculpt-to-game handoff. Use for organic models, characters, creatures, rocks and bake sources.
license: MIT
metadata:
  author: blender-agent-skills
  version: "1.2.0"
---

# Sculpting

The execution model is in blender-core. Handoff goes to blender-retopology-uv, then blender-texture-baking.

## Agents: what you can and cannot do
- Sculpt Mode operators may crash Blender in background mode (-b), including mesh_filter. Never enter Sculpt Mode headless.
- Headless or MCP: prefer object-level procedural operations for remesh, symmetrize, multires, inflate, detail, smooth, and apply.
- Live UI brush strokes need a 3D View region override and can be fragile. Prefer procedural operations, then inspect in the viewport.

## Professional workflow
1. Create a base mesh/blockout at real scale. Establish proportions first.
2. Voxel remesh to unify parts and create even density. Repeat while major forms change.
3. Build primary forms at low resolution, secondary forms at medium resolution, and tertiary detail with Multires 4–6 or normal/displacement maps.
4. Use dynamic topology for concept sculpting, not final topology or multires production.
5. Subdivide Multires on a clean quad base after retopology.
6. Export/retain the high-poly, retopo to a low-poly mesh, UV unwrap, bake normal/AO/curvature, then texture.

## Blender 5.x brushes
| Purpose | Brush types |
|---|---|
| Build volume | CLAY_STRIPS, CLAY, CLAY_THUMB, LAYER, INFLATE, BLOB |
| Shape/move | GRAB, SNAKE_HOOK, ELASTIC_DEFORM, POSE, BOUNDARY, CLOTH |
| Detail/edges | DRAW, DRAW_SHARP, CREASE, PINCH |
| Flatten | PLANE, MULTIPLANE_SCRAPE |
| Cleanup | SMOOTH, SIMPLIFY |
| Masking | MASK, DRAW_FACE_SETS |

Blender 5.0 renamed brush.sculpt_tool to sculpt_brush_type. Check the installed Blender version before using APIs.

## Rules of thumb
- Sculpt at real scale with applied scale.
- Use X symmetry until the final asymmetry pass.
- Use Face Sets to isolate body regions.
- Watch density: a 2 m character at voxel 0.005 can already contain millions of polygons.
- Check silhouette from several angles in flat matcap before adding detail.
- Keep hard-surface kitbash details as separate objects until bake time.
- Run asset QA before baking.

## Gotchas
- Voxel remesh can destroy UVs, vertex groups, and Multires levels. Do it before UVs/rigging.
- Do not change base topology after Multires subdivision; rebuild if needed.
- Symmetrize mirrors across the object's local axis, so center the origin first.
- For shape-key sculpting, enable use_shape_key_edit_mode and edit the active key.
