#!/usr/bin/env bash
# Push the full Sword Storm HTML to this repo (run from a machine with git + gh auth)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
FILE="${1:-}"
if [[ -z "$FILE" || ! -f "$FILE" ]]; then
  echo "Usage: ./deploy.sh /path/to/sword_storm_immersive.html"
  exit 1
fi
cp "$FILE" "$ROOT/sword_storm.html"
# optional: also refresh index redirect
cat > "$ROOT/index.html" <<'EOF'
<!DOCTYPE html>
<html lang="en"><head>
<meta charset="utf-8">
<meta http-equiv="refresh" content="0;url=sword_storm.html">
<title>Sword Storm</title>
</head><body>
<p><a href="sword_storm.html">Enter Sword Storm</a></p>
</body></html>
EOF
git add sword_storm.html index.html
git commit -m "Deploy Sword Storm immersive build" || true
git push origin main
echo "Done. Enable Pages: Settings → Pages → Branch main / root"
echo "URL: https://kjanmotsan-glitch.github.io/sword-storm/"
