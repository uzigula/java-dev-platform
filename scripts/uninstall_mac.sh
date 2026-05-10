#!/bin/bash

# Function to ask for confirmation
confirm() {
    read -r -p "${1:-Are you sure? [y/N]} " response
    case "$response" in
        [yY][eE][sS]|[yY]) 
            true
            ;;
        *)
            false
            ;;
    esac
}


echo "⚠️  Starting Deep Cleanup of Java Build Tools..."

# 1. Initialize SDKMAN if it exists to perform formal uninstalls
export SDKMAN_DIR="$HOME/.sdkman"
if [[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]]; then
    source "$HOME/.sdkman/bin/sdkman-init.sh"
    
    echo "📦 Uninstalling binaries via SDKMAN..."
    # We use '|| true' to prevent the script from stopping if a tool was already removed
    sdk uninstall maven || true
    sdk uninstall gradle || true
    
    # Uninstall all installed Java versions managed by SDKMAN
    # This logic finds installed versions and removes them
    if command -v sdk >/dev/null; then
        echo "☕ Removing all managed JDKs..."
        ls "$SDKMAN_DIR/candidates/java" 2>/dev/null | xargs -I {} sdk uninstall java {} || true
    fi
fi

# 2. Wipe Local Artifact Caches
# These folders often grow to several gigabytes. Cleaning them is essential.
echo "🧹 Wiping local artifact caches (.m2, .gradle)..."
rm -rf "$HOME/.m2/repository" # Deletes downloaded Maven dependencies
rm -rf "$HOME/.gradle/caches" # Deletes Gradle dependency cache
rm -rf "$HOME/.gradle/wrapper" # Deletes Gradle distribution wrappers

# 3. Final SDKMAN Removal
if [ -d "$HOME/.sdkman" ]; then
    echo "🗑️  Removing SDKMAN! core directory..."
    rm -rf "$HOME/.sdkman"
fi

# 4. Cleanup Shell Hooks (zsh and bash)
echo "🔗 Removing shell environment hooks..."
for profile in "$HOME/.zshrc" "$HOME/.bash_profile" "$HOME/.bashrc"; do
    if [ -f "$profile" ]; then
        # Remove lines containing 'sdkman'
        sed -i '' '/sdkman/d' "$profile"
    fi
done

# 5. Extension Removal (Preserving VS Code itself)
if command -v code >/dev/null 2>&1; then
    echo "🧩 Uninstalling Java-related VS Code extensions..."
    code --list-extensions | grep -E 'redhat|vscjava|sonarlint|checkstyle' | xargs -L1 code --uninstall-extension
fi

echo "------------------------------------------------"
echo "✅ Cleanup Complete."
echo "Note: Maven/Gradle binaries and multi-GB caches have been purged."
echo "Visual Studio Code and JetBrains Mono remain installed."