#!/bin/bash
# Setup script to install RSS Reader skill in OpenClaw

set -e

echo "📰 Installing OpenClaw RSS Reader skill..."

# Create symlink from OpenClaw skills directory to project directory
echo "Creating symlink in OpenClaw skills directory..."
sudo rm -rf /usr/local/lib/node_modules/openclaw/skills/rss-reader 2>/dev/null || true
sudo ln -s /data/Projects/openclaw-rss-reader/skills/rss-reader \
         /usr/local/lib/node_modules/openclaw/skills/rss-reader

# Verify symlink
if [ -L "/usr/local/lib/node_modules/openclaw/skills/rss-reader" ]; then
    echo "✅ Symlink created successfully"
    echo "   $(ls -la /usr/local/lib/node_modules/openclaw/skills/rss-reader)"
else
    echo "❌ Failed to create symlink"
    exit 1
fi

# Verify files are accessible
if [ -f "/usr/local/lib/node_modules/openclaw/skills/rss-reader/SKILL.md" ]; then
    echo "✅ Skill files accessible"
else
    echo "❌ Skill files not accessible"
    exit 1
fi

# Check feedparser
if python3 -c "import feedparser" 2>/dev/null; then
    echo "✅ feedparser is installed"
else
    echo "⚠️  feedparser not found. Installing..."
    pip3 install --break-system-packages feedparser
fi

echo ""
echo "🎉 Installation complete!"
echo ""
echo "The RSS Reader skill is now available in OpenClaw."
echo "Use it with natural language requests like:"
echo "  - 'Check my RSS feeds'"
echo "  - 'Show me articles about Python'"
echo "  - 'What's new on simonwillison.net?'"
echo ""
echo "⚠️  NOTE: This symlink does NOT persist across container updates."
echo "Run this script again after any OpenClaw container update:"
echo "  bash /data/Projects/openclaw-rss-reader/setup.sh"
