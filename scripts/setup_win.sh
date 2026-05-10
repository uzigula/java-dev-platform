#!/bin/bash
set -e

echo "🚀 Starting High-Performance Java Setup for Windows 11..."

# 1. Install VS Code and Fonts via Winget
winget install --id Microsoft.VisualStudioCode -e --silent
winget install --id JetBrains.JetBrainsMono -e --silent

# 2. Install SDKMAN! (Requires zip/unzip and curl)
# On Windows, SDKMAN runs best in Git Bash or WSL.
curl -s "https://get.sdkman.io" | bash
source "$HOME/.sdkman/bin/sdkman-init.sh"

# 3. Install Java Stack
sdk install java 21.0.2-tem
sdk install java 17.0.10-tem
sdk install maven
sdk install gradle

# 4. VS Code Extensions
extensions=(
    redhat.java
    vscjava.vscode-java-debug
    vscjava.vscode-java-test
    vscjava.vscode-maven
    sonarsource.sonarlint
)

for ext in "${extensions[@]}"; do
    code.cmd --install-extension $ext
done

echo "✅ Windows Setup Complete. Restart Git Bash."