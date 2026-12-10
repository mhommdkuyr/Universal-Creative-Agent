# External Cinematic Skill Sources

This catalog records the external skill sources requested for the **Anime Film Production** workflow. A source being listed here does not mean its code has been cloned, reviewed, installed, or executed.

## Requested sources

| Purpose | Repository / package | Requested command | Verification status |
|---|---|---|---|
| Disney-style character creation | `manjufkanavi/skills` | `npx skills add manjufkanavi/skills --skill disney-character-creator` | Pending repository and skill-name verification |
| Cinematography | `manjufkanavi/skills` | `npx skills add manjufkanavi/skills --skill cinematographer` | Pending repository and skill-name verification |
| Character / visual production skills | `eternityspring/shuohao-skills` | `npx skills add eternityspring/shuohao-skills` | Repository and exported skill inventory pending |
| 3D animation short generation | `minimax-ai/minimax-h3` | `npx skills add minimax-ai/minimax-h3 --skill 3d-animation-short-generator` | Pending repository and skill-name verification |
| Pixar-inspired advertising workflow | `advibly/skills` | `npx skills add advibly/skills -s pixar-style-ad` | Pending repository and skill-name verification |
| Remotion workflows | `remotion-dev/skills` | `npx skills add remotion-dev/skills` | Repository and exported skill inventory pending |
| HyperFrames | `heygen-com/hyperframes` | `npx skills add heygen-com/hyperframes` | Repository and exported skill inventory pending |
| Motion design / Lottie | `LottieFiles/motion-design-skill` | `npx skills add LottieFiles/motion-design-skill` | Repository and exported skill inventory pending |
| Kling AI camera control | `jeremylongshore/claude-code-plugins-plus-skills` | `npx skills add jeremylongshore/claude-code-plugins-plus-skills --skill klingai-camera-control` | Pending repository and skill-name verification |
| DeerFlow video generation | `zephyrsz/deer-flow/video-generation` | `npx vskill@latest install zephyrsz/deer-flow/video-generation` | Pending package/path verification |
| Cinematic production | `Moh4696/cinematic-skill` | `npx skills add Moh4696/cinematic-skill` | Repository and exported skill inventory pending |

## Integration policy

1. Inspect each source repository's license, README, manifest, skill entrypoint, dependencies, and install scripts before running it.
2. Confirm the exact skill identifier from the repository itself. Do not infer a skill name from a repository name.
3. Prefer importing only the relevant skill instructions and references. Avoid copying entire repositories or unrelated dependencies into this project.
4. Keep original attribution and license notices for any copied or adapted material.
5. Resolve overlaps before enabling multiple skills for the same stage:
   - Character design and character references
   - Cinematography and camera control
   - 3D character animation
   - Commercial / Pixar-inspired advertising
   - Motion graphics and final video assembly
6. Keep the existing `skills/anime-film-production/SKILL.md` as the orchestration entrypoint. External skills are specialist references, not competing top-level workflows.
7. After installation, verify the generated skill files and run a small, isolated smoke test. Record exact versions, commit SHAs, commands, and test results.
8. Never describe a source as installed until its files exist in the target environment and the smoke test passes.

## Execution boundary

GitHub repository integration can version this catalog and orchestration guidance. It cannot, by itself, install packages into the user's ChatGPT account or into a separate local agent runtime. Actual package installation must run in the intended execution environment.
