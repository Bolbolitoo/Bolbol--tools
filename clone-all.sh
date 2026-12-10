#!/usr/bin/env bash
# clone-all.sh — يستورد كل مستودعات bolbol-tools بأمر واحد
# الاستخدام: ./clone-all.sh
# لو المجلد موجود بيعمل git pull لتحديثه، ولو مش موجود بيعمل clone.
set -e
cd "$(dirname "$0")"

clone_or_pull () {
  local url="$1"
  local dir="$2"
  if [ -d "$dir/.git" ]; then
    echo "↻ تحديث $dir ..."
    git -C "$dir" pull --ff-only
  elif [ -d "$dir" ]; then
    echo "! $dir موجود بس مش مستودع git — بتخطاه"
  else
    echo "⬇ استيراد $url ← $dir"
    git clone --depth 1 "$url" "$dir"
  fi
}

echo "== MCP servers =="
clone_or_pull "https://github.com/tavily-ai/tavily-mcp.git"               "mcp/tavily-mcp"
clone_or_pull "https://github.com/modelcontextprotocol/servers.git"    "mcp/modelcontextprotocol-servers"
clone_or_pull "https://github.com/antvis/mcp-server-chart.git"         "mcp/mcp-server-chart"
clone_or_pull "https://github.com/jgraph/drawio-mcp.git"               "mcp/drawio-mcp"
clone_or_pull "https://github.com/figma/mcp-server-guide.git"          "mcp/mcp-server-guide"
clone_or_pull "https://github.com/supabase/mcp.git"                    "mcp/supabase-mcp"
clone_or_pull "https://github.com/microsoft/markitdown.git"            "mcp/markitdown"
clone_or_pull "https://github.com/github/github-mcp-server.git"        "mcp/github-mcp-server"

echo "== YouTube =="
clone_or_pull "https://github.com/Jakeschincariol/youtube-agent-skill.git" "youtube/youtube-agent-skill"

echo "== Motion & montage =="
clone_or_pull "https://github.com/remotion-dev/remotion.git"           "motion/remotion"
clone_or_pull "https://github.com/motion-canvas/motion-canvas.git"     "motion/motion-canvas"

echo "✅ خلص — كل المستودعات موجودة."
