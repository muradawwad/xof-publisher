#!/usr/bin/env bash
set -euo pipefail

MODULES=(
  "xof-engine-spec"
  "xof-engine-runtime"
  "xof-engine-navigation"
  "xof-engine-analytics"
  "xof-engine-data"
  "xof-engine-core"
  "xof-renderer-compose"
)

ROOT="$(pwd)"

for m in "${MODULES[@]}"; do
  if [[ ! -d "$ROOT/$m" ]]; then
    echo "Missing folder: $m (did you unzip all projects side-by-side?)"
    exit 1
  fi
done

for m in "${MODULES[@]}"; do
  echo "==> Publishing $m to mavenLocal..."
  (cd "$ROOT/$m" && ./gradlew publishToMavenLocal)
done

echo ""
echo "✅ Done. All modules published to mavenLocal()."
echo "Now you can build the demo app (if present):"
echo "  cd xof-demo-app && ./gradlew :composeApp:assembleDebug"
