# Salesforce MCP Setup — True Legacy Homes

Use this skill to connect your Claude Code / Claude Desktop to the True Legacy Homes Salesforce MCP server.

---

## Prerequisites

- Access to True Legacy Homes Salesforce (you must have an active account)
- VS Code with Claude Code installed
- Your True Legacy Homes email address

---

## Setup Steps

### 1. Run the setup script

Open your terminal and run the following command:

```bash
bash <(curl -s https://raw.githubusercontent.com/truelegalyhomes/truelegalyhomes-mcp/main/skills/setup-salesforce.sh)
```

It will prompt you for one thing:

```
Enter your True Legacy Homes Salesforce email: 
```

The script will automatically update your Claude settings and open the Salesforce authentication page in your browser.

---

### 2. Complete the Salesforce login

A browser window will open asking you to sign into Salesforce. Complete the login — you only need to do this once. Your tokens are stored securely and reused automatically.

---

### 3. Verify the connection in VS Code

1. Open VS Code
2. Open Claude Code
3. Type `/mcp` and press Enter
4. You should see `salesforce` listed as a connected MCP server

---

## You're connected!

You can now ask Claude things like:
- *"Show me all open opportunities in Salesforce"*
- *"Find the contact record for John Smith"*
- *"Create a new lead for..."*

---

## Troubleshooting

**Don't see the MCP server after `/mcp`?**
- Double-check your email is correct in `settings.json`
- Make sure you completed Step 3 in the same browser you use for Salesforce
- Try restarting VS Code

**Getting an auth error?**
- Re-visit the OAuth URL in Step 3 to re-authenticate
- Make sure you're logged into Salesforce in your browser first

---

## Questions?
Contact Brett at brett@truelegacyhomes.com
