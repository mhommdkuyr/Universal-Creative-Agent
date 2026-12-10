#!/usr/bin/env bash
set -Eeuo pipefail

# Installs only sources with a verified permissive license and a compatible,
# useful role in the current Anime Film Production workflow.
# Run from the target project root; the Skills CLI will ask which agents to target.

if ! command -v node >/dev/null 2>&1 || ! command -v npx >/dev/null 2>&1; then
  echo "ERROR: Node.js and npx are required." >&2
  exit 1
fi
node -e 'const major=Number(process.versions.node.split(".")[0]); if (major < 18) { console.error("ERROR: Node.js 18+ required; found " + process.version); process.exit(1); }'

install_skill() {
  local repo="$1" skill="$2"
  printf '\n==> Installing %s from %s\n' "$skill" "$repo"
  npx --yes skills add "$repo" --skill "$skill" --agent codex --copy --no-telemetry -y
}

install_skill "eternityspring/shuohao-skills" "character-refs"
install_skill "LottieFiles/motion-design-skill" "motion-design"
install_skill "heygen-com/hyperframes" "hyperframes"
install_skill "heygen-com/hyperframes" "remotion-to-hyperframes"
install_skill "Moh4696/cinematic-skill" "cinematic-film"

cat <<'MSG'

Skill files installed by the Skills CLI.
This script does not install Blender, FFmpeg, Python packages, video providers,
API credentials, or image-generation backends. Review each skill's README and
run its documented smoke test before using it for production.
MSG
