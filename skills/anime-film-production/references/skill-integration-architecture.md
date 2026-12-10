# Cinematic Skill Integration Architecture

This is an original integration contract for the Anime Film Production workflow. It describes how to use the audited external sources without copying their unlicensed implementation or forcing incompatible runtimes into one pipeline.

## 1. Stage ownership

| Production stage | Primary owner | Optional specialist |
|---|---|---|
| Story and dramatic beats | Anime Film Production orchestrator | Cinematographer concepts; MiniMax Hub skill only inside MiniMax Hub |
| Character identity and references | Project character manifest + approved anchor image | Shuohao `character-refs`; Disney-character-creator concepts after license/dependency review |
| Shot design and continuity | Project shot schema | Cinematographer reference |
| 3D modeling, rigging, acting, environment, lighting | Blender pipeline | No external skill replaces Blender inspection |
| Generated video shots | User-approved provider adapter | Kling camera control or DeerFlow video-generation when credentials are configured |
| Motion graphics and 2D layers | Native project motion spec | Lottie motion-design |
| Final assembly | Choose one renderer per deliverable | Blender/FFmpeg, Remotion, HyperFrames, or Cinematic Film |

## 2. Character identity manifest

Use one canonical character record as the source of truth. The image anchor must be approved before derived views or shot generation.

Required fields:

- `character_id`: stable kebab-case identifier.
- `version`: increment on approved identity changes.
- `name`, `role`, `species_or_human_description`.
- `personality_traits`: three concise traits.
- `silhouette_and_proportions`, `face_shape`, `eyes`, `hair_or_fur`.
- `wardrobe`, `palette`, `signature_props`.
- `visual_anchor_path` and `visual_anchor_sha256` once an image exists.
- `image_provider`, `model`, `seed`, `created_at`.
- `approval_state`: `draft`, `anchor_pending_review`, `approved`, or `superseded`.

Rules:

1. Do not invent sensitive or defining identity details when they materially affect the character; ask for missing critical facts.
2. Generate or select one front/full-body anchor first.
3. Derive side, back, face, and detail references from the approved anchor, not independently from text.
4. Keep old versions. Mark dependent references stale when the anchor, description, or style snapshot changes.
5. Record the provider and model for each generated image. Never expose API keys in manifests or logs.

## 3. Shot specification

Every shot is a separate record. The duration is project-defined; five seconds is a useful starting unit for some text-to-video providers, not a universal constraint.

| Field | Required content |
|---|---|
| `shot_id`, `scene_id` | Stable identifiers |
| `duration_seconds` | Positive duration, aligned to the edit |
| `dramatic_beat` | What changes emotionally or causally |
| `subjects` | Canonical character IDs only |
| `action` | One readable primary action |
| `composition` | Shot size, angle, subject placement, foreground/background |
| `camera` | Movement, lens intent, focus/depth-of-field intent |
| `lighting` | Key/fill/rim, source direction, contrast, practicals |
| `continuity` | Screen direction, 180-degree axis, eyeline, matching action, spatial anchors |
| `performance` | Anticipation, primary action, follow-through, facial beat, secondary motion |
| `audio` | Dialogue attribution, SFX, ambience, music cue |
| `render` | Engine/provider, aspect ratio, resolution, fps |
| `approval_state` | `planned`, `approved`, `generated`, `qc_passed`, or `rejected` |

A shot cannot enter assembly until its references and continuity checks pass. A provider-generated shot must be checked against the approved character and scene anchors.

## 4. Camera-control adapter

The Kling adapter is optional and provider-specific. Convert the authored camera move into a single supported axis for a simple camera-control request. Do not send multiple non-zero movement axes in simple mode. Keep the abstract camera move in the shot record even when the provider cannot express it exactly; record any lost movement in translation notes.

If Kling credentials or current API support are unavailable, retain the camera specification for Blender blocking rather than fabricating a successful provider request.

## 5. Motion-design adapter

Use Lottie motion-design principles for graphic and interface layers:

- Define emotional intent before timing.
- Use a clear primary action plus restrained secondary and ambient motion.
- Use directional easing: decelerate into entrances, accelerate out of exits.
- Keep motion personality consistent across a project.
- Review hierarchy, timing, legibility, and motion collisions.

Do not apply UI micro-animation timing tables mechanically to character acting. Character animation needs weight, anticipation, arcs, overlap, and performance timing.

## 6. Renderer selection

Choose one primary final compositor for each deliverable:

- **Blender + FFmpeg:** 3D character animation, environments, physically lit scenes, rendered footage, and audio mix.
- **Remotion:** React-authored compositions and editable programmatic graphics.
- **HyperFrames:** HTML/GSAP timeline composition with frame-deterministic rendering. Import Blender renders as media clips; geometry is not editable inside HyperFrames.
- **Cinematic Film:** narrated documentary/explainer board built from code, photos, maps, documents, and timed typography. Not a substitute for 3D character animation.

Avoid rendering the same project through multiple frameworks unless a specific shot or layer has a documented reason to be external.

## 7. Provider and cost gates

Before any paid or quota-consuming generation:

1. Confirm the provider is available in the target runtime.
2. Confirm the user has authorized the provider and the intended use of its credits.
3. Estimate shot count, duration, resolution, and likely retries.
4. Generate one representative test shot.
5. Review identity, motion, camera, text, and artifacts.
6. Continue only after the test passes.

A skill file is not a credential, and the presence of an API adapter is not proof that a provider account is connected.

## 8. Quality gates

- Character identity matches the approved anchor.
- Screen direction, eyeline, props, wardrobe, and spatial layout remain continuous.
- Camera movement is motivated and physically coherent.
- Character acting includes anticipation, follow-through, and secondary motion where appropriate.
- Motion graphics do not compete with the hero action.
- Dialogue is attributable to the correct character and synchronized.
- The final video is decoded and checked at the beginning, middle, end, and every high-risk transition.
- The delivery report lists actual outputs, render settings, test evidence, and unresolved defects.
