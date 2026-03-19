#!/bin/bash

echo ""
echo "True Legacy Homes — Salesforce MCP Setup"
echo "-----------------------------------------"
echo ""
read -p "Enter your True Legacy Homes Salesforce email: " EMAIL

# Validate email looks right
if [[ "$EMAIL" != *@truelegacyhomes.com ]]; then
  echo ""
  echo "⚠️  Warning: That doesn't look like a True Legacy Homes email."
  read -p "Continue anyway? (y/n): " CONFIRM
  if [[ "$CONFIRM" != "y" ]]; then
    echo "Setup cancelled."
    exit 1
  fi
fi

SETTINGS_FILE="$HOME/.claude/settings.json"

# Create ~/.claude if it doesn't exist
mkdir -p "$HOME/.claude"

# If settings.json doesn't exist, create it fresh
if [ ! -f "$SETTINGS_FILE" ]; then
  cat > "$SETTINGS_FILE" <<EOF
{
  "mcpServers": {
    "salesforce": {
      "type": "http",
      "url": "https://salesforce-mcp.brett-35e.workers.dev/mcp",
      "headers": {
        "X-SF-User": "$EMAIL"
      }
    }
  }
}
EOF
  echo ""
  echo "✅ Created ~/.claude/settings.json"
else
  # settings.json exists — check if salesforce block is already there
  if grep -q '"salesforce"' "$SETTINGS_FILE"; then
    # Update the existing email
    sed -i.bak "s|\"X-SF-User\": \".*\"|\"X-SF-User\": \"$EMAIL\"|" "$SETTINGS_FILE"
    echo ""
    echo "✅ Updated existing Salesforce entry in ~/.claude/settings.json"
  else
    echo ""
    echo "⚠️  ~/.claude/settings.json already exists with other content."
    echo "    Please manually add the following inside your \"mcpServers\" block:"
    echo ""
    echo '    "salesforce": {'
    echo '      "type": "http",'
    echo "      \"url\": \"https://salesforce-mcp.brett-35e.workers.dev/mcp\","
    echo '      "headers": {'
    echo "        \"X-SF-User\": \"$EMAIL\""
    echo '      }'
    echo '    }'
    echo ""
  fi
fi

# Open Salesforce login first
echo "Opening Salesforce login in your browser..."
SF_LOGIN="https://truelegacyhomes2.my.salesforce.com/"

if command -v open &> /dev/null; then
  open "$SF_LOGIN"
elif command -v xdg-open &> /dev/null; then
  xdg-open "$SF_LOGIN"
else
  echo "Could not open browser automatically. Please sign into Salesforce first:"
  echo "$SF_LOGIN"
fi

echo ""
read -p "Press Enter once you're signed into Salesforce..."

# Open the OAuth URL in the default browser
OAUTH_URL="https://salesforce-mcp.brett-35e.workers.dev/oauth/authorize?user=$EMAIL"

echo ""
echo "Opening Salesforce authentication in your browser..."
echo ""

if command -v open &> /dev/null; then
  open "$OAUTH_URL"           # macOS
elif command -v xdg-open &> /dev/null; then
  xdg-open "$OAUTH_URL"       # Linux
else
  echo "Could not open browser automatically. Please visit this URL manually:"
  echo "$OAUTH_URL"
fi

echo ""
echo "✅ Setup complete! Once you've authenticated in the browser:"
echo "   1. Open VS Code"
echo "   2. Open Claude Code"
echo "   3. Type /mcp and press Enter"
echo "   4. You should see 'salesforce' listed as a connected server"
echo ""
