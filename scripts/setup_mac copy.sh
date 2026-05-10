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

echo "⚠️  Starting Surgical Cleanup..."

# 1. VS Code Extensions (Usually safe to remove as they are metadata)
if command -v code >/dev/null 2>&1; then
    if confirm "Do you want to uninstall Java-related VS Code extensions?"; then
        echo "🧩 Uninstalling extensions..."
        code --list-extensions | grep -E 'redhat|vscjava|sonarlint|checkstyle|shengchen' | xargs -L1 code --uninstall-extension
    fi
fi

# 2. SDKMAN! and Java Components
if [ -d "$HOME/.sdkman" ]; then
    echo ""
    echo "--- DANGER ZONE ---"
    echo "This will delete ALL Java versions, Maven, and Gradle binaries."
    if confirm "Do you want to delete SDKMAN and all managed Java components?"; then
        echo "🗑️  Removing SDKMAN! and all managed JVMs..."
        rm -rf "$HOME/.sdkman"
        
        # Cleanup Shell Hooks
        echo "🔗 Cleaning shell environment hooks..."
        for profile in "$HOME/.zshrc" "$HOME/.bash_profile" "$HOME/.bashrc"; do
            if [ -f "$profile" ]; then
                sed -i '' '/sdkman/d' "$profile"
            fi
        done
        echo "✅ SDKMAN and Java components purged."
    else
        echo "px Skipping SDKMAN removal."
    fi
fi

# 3. Artifact Caches (Optional deep clean)
if [ -d "$HOME/.m2" ] || [ -d "$HOME/.gradle" ]; then
    echo ""
    if confirm "Do you want to clear local artifact caches (~/.m2 and ~/.gradle)? (Reclaims disk space)"; then
        echo "🧹 Wiping caches..."
        rm -rf "$HOME/.m2/repository"
        rm -rf "$HOME/.gradle/caches"
        echo "✅ Caches cleared."
    fi
fi

echo "------------------------------------------------"
echo "✅ Cleanup process finished."