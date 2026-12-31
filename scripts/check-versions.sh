#!/usr/bin/env bash
# Fails if a JSON file is broken or the version is not the same everywhere.
# Usage: scripts/check-versions.sh   (needs python3; run it before a release)
set -euo pipefail
cd "$(dirname "$0")/.."
python3 - <<'PY'
import json, re, sys

errors, docs = [], {}
for path in (".claude-plugin/plugin.json", ".claude-plugin/marketplace.json", "evals/evals.json", "evals/triggers.json"):
    try:
        with open(path, encoding="utf-8") as f:
            docs[path] = json.load(f)
    except (OSError, ValueError) as e:
        errors.append(f"{path}: {e}")

found = {}
def text(place, path, pattern):
    with open(path, encoding="utf-8") as f:
        m = re.search(pattern, f.read(), re.M)
    found[place] = m.group(1) if m else None

plugin = docs.get(".claude-plugin/plugin.json")
if plugin is not None:
    found["plugin.json"] = plugin.get("version")
market = docs.get(".claude-plugin/marketplace.json")
if market is not None:
    found["marketplace.json metadata"] = market.get("metadata", {}).get("version")
    for p in market.get("plugins", []):
        found[f"marketplace.json plugin {p.get('name')}"] = p.get("version")
text("SKILL.md", "skills/mobile-app-audit/SKILL.md", r'^  version: "([^"]+)"')
text("README.md badge", "README.md", r"badge/version-([0-9.]+)-")
text("README.md badge text", "README.md", r'alt="Version ([0-9.]+)"')
text("CHANGELOG.md, newest version", "CHANGELOG.md", r"^## ([0-9]+\.[0-9]+\.[0-9]+)")

if None in found.values() or len(set(found.values())) != 1:
    errors.append("versions missing or different:")
    errors += [f"  {v}  {k}" for k, v in found.items()]
if errors:
    print("\n".join(errors))
    sys.exit("Version check failed.")
print(f"Version check passed: {found['plugin.json']} in {len(found)} places.")
PY
