#!/bin/sh
# Claude Code runs this before an action. It passes the action to Grrrds, which answers on the same screen.
# Without python3, say so. Any other failure stops the action, in the versions of Claude Code that can.
if command -v python3 >/dev/null 2>&1; then
  python3 -I "${CLAUDE_PLUGIN_ROOT}/run.py" guard run
else
  echo '{"systemMessage":"Grrrds can’t check anything, because python3 is missing. Install Python, or remove this plugin."}'
fi
