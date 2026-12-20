#!/bin/bash
set -euo pipefail
# Unlike computer-1, Harbor's installed Codex agent does not start an X desktop.
bash /app/start-desktop.sh
exec /app/start-main.sh
