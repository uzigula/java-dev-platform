#!/bin/bash

# 1. Version Check & Self-Correction
REQUIRED_BASH_VERSION=4
CURRENT_BASH_VERSION=$(echo $BASH_VERSION | cut -d. -f1)

if [ "$CURRENT_BASH_VERSION" -lt "$REQUIRED_BASH_VERSION" ]; then
    echo "⚠️  Detected legacy Bash ($BASH_VERSION). SDKMAN! requires Bash 4+."
    
    # Check if Homebrew has a modern Bash
    if ! brew list bash >/dev/null 2>&1; then
        echo "Installing modern Bash via Homebrew..."
        brew install bash
    fi
    
    echo "🚀 Re-running script with modern Bash..."
    exec /opt/homebrew/bin/bash "$0" "$@"
fi

# --- Everything below this line runs in Bash 5.x ---
set -e
echo "✅ Running in Bash: $BASH_VERSION"

# 2. Permission Guard (The "Self-Healing" Layer)
# Ensures your user owns the necessary config files
FILES_TO_FIX=( "$HOME/.bash_profile" "$HOME/.zshrc" "$HOME/.bashrc" )

echo "🛡️ Checking file permissions..."
for file in "${FILES_TO_FIX[@]}"; do
    if [ -f "$file" ] && [ ! -w "$file" ]; then
        echo "⚠️  Fixing permissions for $file (Password may be required)"
        sudo chown $(whoami) "$file"
        chmod u+w "$file"
    elif [ ! -f "$file" ]; then
        # Create it if it doesn't exist so SDKMAN doesn't fail on 'touch'
        touch "$file"
    fi
done

# 3. VS Code Detection
if command -v code >/dev/null 2>&1 || [ -d "/Applications/Visual Studio Code.app" ]; then
    echo "✔ VS Code detected. Skipping installation."
else
    echo "Installing VS Code..."
    brew install --cask visual-studio-code
fi

# 4. Font Installation
brew install --cask font-jetbrains-mono 2>/dev/null || echo "✔ Font already present."

# 5. SDKMAN! Setup
if [ ! -d "$HOME/.sdkman" ]; then
    echo "Installing SDKMAN!..."
    curl -s "https://get.sdkman.io" | bash
fi

# Load SDKMAN! (Requires modern bash)
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# 6. Java Version Management
echo "Syncing Java versions..."
sdk install java 21.0.2-tem || true
sdk install java 17.0.10-tem || true
sdk install maven || true

# 7. Extension Refresh
echo "Updating VS Code extensions..."
extensions=(
    redhat.java
    vscjava.vscode-java-debug
    vscjava.vscode-java-test
    vscjava.vscode-maven
    SonarSource.sonarlint-vscode
    shengchen.vscode-checkstyle
)

# Disable 'exit on error' for the loop to prevent "make" from crashing
set +e 

for ext in "${extensions[@]}"; do
    echo "Installing $ext..."
    # We capture the output to keep the terminal clean
    if code --install-extension "$ext" --force > /dev/null 2>&1; then
        echo "✅ $ext installed successfully."
    else
        echo "⚠️  Warning: Could not find $ext. It may have been renamed or moved."
    fi
done

# Re-enable 'exit on error'
set -e
# Force SDKMAN to recognize the tools in the current sub-shell
source "$HOME/.sdkman/bin/sdkman-init.sh"
echo "✅ SDKMAN initialized for this session."



echo "------------------------------------------------"
echo "✅ Setup Complete."