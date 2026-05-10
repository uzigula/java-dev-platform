#!/bin/bash
set -e

echo "⚠️  Starting Cleanup for Windows 11..."

# 1. Remove VS Code Extensions
echo "Removing VS Code extensions..."
code.cmd --list-extensions | grep -E 'redhat|vscjava|sonarlint' | xargs -L1 code.cmd --uninstall-extension

# 2. Uninstall via Winget
echo "Uninstalling VS Code and JetBrains Mono..."
winget uninstall --id Microsoft.VisualStudioCode -e
winget uninstall --id JetBrains.JetBrainsMono -e

# 3. Remove SDKMAN!
echo "Removing SDKMAN! directory..."
rm -rf "$HOME/.sdkman"

# 4. Clean up VS Code User Data (Optional/Deep Clean)
# Uncomment the next line to wipe all VS Code settings/history
# rm -rf "$APPDATA/Code"

echo "✅ Windows Cleanup Complete."