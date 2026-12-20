#!/bin/bash
set -euo pipefail
mkdir -p /workspace/output /workspace/exports
# Harbor owns display :1 (computer-1 or the CLI image's start script starts the desktop and
# Chromium). The workstation runs no local app of its own (2026-10-25).
exec sleep infinity
