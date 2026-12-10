# External Cinematic Skill Sources

Audit snapshot: 2026-12-10. This catalog distinguishes source verification, compatibility, licensing, and live security findings. A listed source is not automatically approved for installation.

## Audited sources

| Capability | Repository and exact skill path | Corrected install command | Source / compatibility result |
|---|---|---|---|
| Character creation | [manjufkanavi/skills](https://github.com/manjufkanavi/skills), `creative/disney-character-creator/SKILL.md` | `npx skills add manjufkanavi/skills --skill disney-character-creator` | Uses `clarify()` and mflux/FLUX scripts. No repository-level license was found in the inspected tree. Do not vendor or execute before license and dependency review. |
| Cinematography | [manjufkanavi/skills](https://github.com/manjufkanavi/skills), `cinematographer/SKILL.md` | `npx skills add manjufkanavi/skills --skill cinematographer` | Python entrypoint plus scripts/references and character-prompt integration. No repository-level license found. Reference concepts only pending review. |
| Character references | [eternityspring/shuohao-skills](https://github.com/eternityspring/shuohao-skills), `skills/character-refs/SKILL.md` | `npx skills add eternityspring/shuohao-skills --skill character-refs` | Apache-2.0 plus NOTICE. Node 18+ and configured image provider required for image generation. No `shot-recipes` skill found in inspected inventory. |
| 3D animated short | [MiniMax-AI/MiniMax-H3](https://github.com/MiniMax-AI/MiniMax-H3), `skills/3d-animation-short-generator/SKILL.md` | `npx skills add MiniMax-AI/MiniMax-H3 --skill 3d-animation-short-generator` | MiniMax Hub-only tools; not portable to a generic agent harness. No repository LICENSE found in inspected tree. |
| Stylized advertising | [Advibly/skills](https://github.com/Advibly/skills), `pixar-style-ad/SKILL.md` | `npx skills add Advibly/skills --skill pixar-style-ad` | Skill exists with references. No LICENSE found in inspected tree. Do not vendor pending license clarification. |
| Remotion | [remotion-dev/skills](https://github.com/remotion-dev/skills), `skills/remotion-best-practices/SKILL.md` | `npx skills add remotion-dev/skills --skill remotion-best-practices` | Router with specialized skills. Only for React/Remotion projects; review license for commercial use. Not selected for active installation. |
| HyperFrames | [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes), `skills/hyperframes/SKILL.md` | `npx skills add heygen-com/hyperframes --skill hyperframes` | Apache-2.0. HTML/GSAP frame-deterministic composition. Skill requests a usage event; never send telemetry without explicit user consent. Live Snyk audit: Medium risk, 2 issues. Quarantined pending review. |
| Remotion migration | [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes), `skills/remotion-to-hyperframes/SKILL.md` | `npx skills add heygen-com/hyperframes --skill remotion-to-hyperframes` | Apache-2.0. Live Snyk audit: Medium risk, 1 issue. Quarantined pending review. |
| Motion design | [LottieFiles/motion-design-skill](https://github.com/LottieFiles/motion-design-skill), `skills/motion-design/SKILL.md` | `npx skills add LottieFiles/motion-design-skill --skill motion-design` | MIT. Live Snyk audit: Critical risk, 1 issue. Not active; quarantined pending investigation. |
| Kling camera control | [jeremylongshore/claude-code-plugins-plus-skills](https://github.com/jeremylongshore/claude-code-plugins-plus-skills), `plugins/saas-packs/klingai-pack/skills/klingai-camera-control/SKILL.md` | `npx skills add https://github.com/jeremylongshore/claude-code-plugins-plus-skills/tree/main/plugins/saas-packs/klingai-pack/skills/klingai-camera-control` | Path found via independent indexes; GitHub API endpoint redirected during audit. Requires Kling API. License not independently confirmed. |
| DeerFlow video generation | [Zephyrsz/deer-flow](https://github.com/Zephyrsz/deer-flow), `skills/public/video-generation/SKILL.md` | `npx vskill@latest install Zephyrsz/deer-flow/skills/public/video-generation` | MIT. Uses outbound Gemini/MiniMax APIs, environment keys, polling and downloads. Review script and adapt paths before use. No credentials supplied; not executed. |
| Code-built cinematic film | [Moh4696/cinematic-skill](https://github.com/Moh4696/cinematic-skill), `skills/cinematic-film/SKILL.md` | `npx skills add Moh4696/cinematic-skill --skill cinematic-film` | MIT. Live audit: Gen Agent Trust Hub Medium warning for dynamic execution, shell command execution, external downloads and indirect prompt injection; the TTS component can execute arbitrary shell commands via a user-provided template. Socket: Critical, 3 `gptAnomaly` alerts. Snyk: Medium, 1 issue. Not active; quarantined. |

## Live security audit and installation policy

The Skills CLI completed an actual security assessment during installation on GitHub Actions:

| Skill | Gen Agent Trust Hub | Socket | Snyk | Decision |
|---|---|---|---|---|
| character-refs | Safe | 0 alerts | Low | Active |
| motion-design | Safe | 0 alerts | Critical, 1 issue | Quarantined |
| hyperframes | Safe | 0 alerts | Medium, 2 issues | Quarantined |
| remotion-to-hyperframes | Safe | 0 alerts | Medium, 1 issue | Quarantined |
| cinematic-film | Medium: dynamic execution, shell commands, external downloads, indirect prompt injection | Critical, 3 `gptAnomaly` alerts | Medium, 1 issue | Quarantined |

The installer initially copied all five skills, but the live audit results were reviewed after that run. The four flagged skills were removed from the active Codex skill directory and lockfile. Their source/license notes remain here for future manual review. Do not reinstall them or bypass the audit without examining the exact findings and source files.

## Integration decisions

1. Keep `skills/anime-film-production/SKILL.md` as the single orchestration entrypoint.
2. Use the project-native Blender workflow for rigging, character acting, 3D environments, lighting and final 3D renders.
3. Use the safe `character-refs` workflow only after an approved character brief and configured image provider.
4. Use cinematography concepts for shot planning as independently authored guidance; do not copy unlicensed source implementations.
5. Apply motion-design principles selectively as independently authored guidance, not by loading the quarantined Lottie skill.
6. Choose one primary final compositor per deliverable: Blender/FFmpeg for 3D; Remotion or HyperFrames only after their respective security findings are reviewed; code-built film rendering only after the TTS shell execution path is removed or safely sandboxed.
7. Treat MiniMax Hub and Kling as external providers requiring account access and explicit generation approval.
8. Never execute third-party scripts before reading code, dependencies, permissions, network destinations and output paths.
9. Never claim installation, generation or validation without a real runtime test and evidence.

## Current installation boundary

Only `character-refs` is installed under `.agents/skills/` for Codex. The lockfile contains only that skill. The other four first-run installs were removed after the live security scan. The repeatable installer is `scripts/install-audited-cinematic-skills.sh`; the workflow `.github/workflows/install-audited-cinematic-skills.yml` repeats the install, verifies that no quarantined skill is active, preserves license notices, and commits the verified result.

The Composio-hosted Anime Film Production skill is a separate saved instruction set. It does not install these third-party skill packages into ChatGPT's built-in skill system or a user's local computer.
