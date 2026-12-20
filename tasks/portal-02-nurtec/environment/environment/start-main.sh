#!/bin/bash
set -euo pipefail
mkdir -p /workspace/output /workspace/exports
# Harbor owns display :1. The local editor joins it after computer-1 (or oracle)
# starts the desktop. It is minimized once so Chromium receives initial focus.
(
  export DISPLAY=:1
  until xdpyinfo >/dev/null 2>&1; do sleep 0.25; done
  until wmctrl -m >/dev/null 2>&1; do sleep 0.25; done
  python -m ehr_mock.editor --forms /workspace/forms --output /workspace/output > /tmp/pdf-desk.log 2>&1 &
  for n in {1..100}; do
    wid=$(xdotool search --name '^PDF Desk' 2>/dev/null | head -1 || true)
    if [ -n "$wid" ]; then xdotool windowminimize "$wid"; break; fi
    sleep 0.1
  done
) &
exec sleep infinity

