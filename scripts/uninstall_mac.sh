#!/bin/bash
echo "⚠️  Starting Deep Cleanup of Java Build Tools..."

# Initialize SDKMAN so we can use the 'sdk' command
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

// Function to confirm user actions
confirm() {
    read -r -p "${1:-Are you sure? [y/N]} " response
    case "$response" in [yY][eE][sS]|[yY]) true ;; *) false ;; esac
}

# Function to uninstall all versions of a candidate
uninstall_all_versions() {
    local candidate=$1
    echo "🔍 Checking for installed versions of $candidate..."
    
    # Get only the versions marked with '*' or '>' (installed) from sdk list
    # We use awk to pull the version string from the SDKMAN output
    versions=$(sdk list "$candidate" | grep -E '(\*|>) ' | awk '{print $NF}')

    if [ -z "$versions" ]; then
        echo "✅ No installed versions of $candidate found."
    else
        for ver in $versions; do
            echo "🗑️  Uninstalling $candidate $ver..."
            sdk uninstall "$candidate" "$ver"
        done
    fi
}

if confirm "Do you want to uninstall Maven and Gradle components?"; then
    uninstall_all_versions "maven"
    uninstall_all_versions "gradle"
fi

if [ -d "$HOME/.sdkman" ]; then
    if confirm "Do you want to completely remove SDKMAN from this Mac?"; then
        rm -rf "$HOME/.sdkman"
        # Remove the lines from shell profiles
        sed -i '' '/sdkman/d' ~/.zshrc ~/.bash_profile 2>/dev/null || true
        echo "✅ SDKMAN and all components purged."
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