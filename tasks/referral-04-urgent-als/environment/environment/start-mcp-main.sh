#!/bin/bash
set -euo pipefail
mkdir -p /workspace/output
# No desktop: the agent CLI reaches the EHR through its MCP tools (http://gateway:8080/mcp).
exec sleep infinity
