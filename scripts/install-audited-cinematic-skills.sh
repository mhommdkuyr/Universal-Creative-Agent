#!/usr/bin/env bash
set -Eeuo pipefail

# Only the character reference skill passed the live security audit.
# Other requested sources remain documented but are quarantined pending review.
# Run from the target project root.

if ! command -v node >/dev/null 2>&1 || ! command -v npx >/dev/null 2>&1; then
  echo "ERROR: Node.js and npx are required." >&2
  exit 1
fi
node -e 'const [major,minor]=process.versions.node.split(".").map(Number); if (major < 22 || (major === 22 && minor < 20)) { console.error("ERROR: Node.js 22.20+ required; found " + process.version); process.exit(1); }'

printf '\n==> Installing character-refs from eternityspring/shuohao-skills\n'
npx --yes skills add eternityspring/shuohao-skills --skill character-refs --agent codex --copy --no-telemetry -y

cat <<'MSG'

Installed: character-refs (passed the live security audit at Low Risk).
LottieFiles motion-design, HyperFrames, Remotion-to-HyperFrames, and
Moh4696 cinematic-film are intentionally excluded from active installation
because the live skills.sh audit raised critical or medium findings.
This script does not install Blender, FFmpeg, Python packages, video providers,
API credentials, or image-generation backends.
MSG
