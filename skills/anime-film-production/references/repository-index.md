# Anime Film Production: Repository Index

هذه قائمة مصادر المستخدم لمهارة الأنمي الجديدة. لم يتم افتراض أن الأوامر القديمة ما زالت صالحة؛ يجب فحص HEAD الحالي وREADME والملفات والـ CLI قبل التنفيذ.

| Repository | Role indicated by supplied commands | Initial checks |
|---|---|---|
| [noroi-iwai](https://github.com/ChetasLua/noroi-iwai) | Python film generation, event generation, voice, band processing, mix, assembly | Inspect tools/film.py, tools/events.py, audio/*.mjs, package files, environment files |
| [don-film](https://github.com/ChetasLua/don-film) | Film generation and audio assembly | Inspect tools/film.py, audio scripts, dependencies, CLI options |
| [go-satori](https://github.com/ChetasLua/go-satori) | Still generation, film, events, voice, wordless voice, audio mix, assembly | Inspect tools/still.py, tools/film.py, tools/events.py, audio/*.mjs |
| [agent-demos](https://github.com/RezAIT00/agent-demos) | Interactive agent/world demonstrations; user noted worlds-within-worlds | Inspect prompts/worlds-within-worlds and browser prerequisites |
| [blender-film-making](https://github.com/manfye/blender-film-making) | Blender film-making instructions and skills | Inspect README, skill manifests, actual skill IDs and supported installation syntax |

## Important
- These are upstream repositories, not forks owned by this account.
- Do not copy their code wholesale into this project. Clone or inspect upstream under an isolated workspace and respect each repository's license.
- Do not run the provided commands as one batch. Verify every command and dependency against current upstream files first.
- Capture commit SHA, retrieval date, license, setup requirements, and test/render evidence in a per-repository audit report.
- Treat missing network access as an unresolved audit, not a successful checkout.
