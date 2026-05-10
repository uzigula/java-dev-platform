if command -v code >/dev/null 2>&1; then
    echo "🧩 Uninstalling Java-related VS Code extensions..."
    code --list-extensions | grep -E 'redhat|vscjava|sonarlint|checkstyle|vscjava|remote-containers|vscode-docker' | xargs -L1 code --uninstall-extension
fi