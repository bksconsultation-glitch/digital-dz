#!/bin/bash
source ~/.zshrc 2>/dev/null || source ~/.bashrc 2>/dev/null || true
export PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:$PATH"

cd "/Users/louaiboukous/Library/Application Support/Claude/local-agent-mode-sessions/f5af3da6-3160-4d34-91e4-7d7543857225/210be223-da8f-4aed-b218-c21aa55d0197/agent/local_ditto_210be223-da8f-4aed-b218-c21aa55d0197/outputs"

echo "🚀 Deploying Digital Solutions Hub to Vercel..."
echo ""

# Create index.html if not done yet
cp digital-solutions-hub.html index.html 2>/dev/null || true

# Create minimal vercel.json
cat > vercel.json << 'VEOF'
{
  "version": 2,
  "builds": [{"src": "*.html", "use": "@vercel/static"}]
}
VEOF

# Try vercel CLI
if command -v vercel &>/dev/null; then
    vercel deploy --yes --name digital-solutions-hub
elif command -v npx &>/dev/null; then
    npx vercel@latest deploy --yes --name digital-solutions-hub
else
    echo "⚠️  Vercel CLI not found. Installing..."
    npm install -g vercel
    vercel deploy --yes --name digital-solutions-hub
fi

echo ""
echo "✅ Copy the URL above — that's your live site!"
read -p "Press Enter to close..."
