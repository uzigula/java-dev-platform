#!/bin/bash
set -e

echo "🚀 Starting Podman Infrastructure Setup..."

# 1. Validate if Podman is installed
if ! command -v podman >/dev/null 2>&1; then
    echo "📥 Podman not found. Installing via Homebrew..."
    brew install podman
else
    echo "✅ Podman binary detected."
fi

# 2. Setup and Start Podman Machine (The VM Layer)
# Check if a machine already exists
if ! podman machine list --format "{{.Name}}" | grep -q "podman-machine-default"; then
    echo "🏗️  Initializing Podman machine (this may take a minute)..."
    podman machine init
else
    echo "✅ Podman machine already initialized."
fi

# Check if the machine is running
MACHINE_STATUS=$(podman machine inspect --format '{{.State}}' podman-machine-default 2>/dev/null || echo "stopped")

if [ "$MACHINE_STATUS" != "running" ]; then
    echo "🔌 Starting Podman machine..."
    podman machine start
else
    echo "✅ Podman machine is already running."
fi

# 3. Install VS Code Dev Containers Extension
if command -v code >/dev/null 2>&1; then
    echo "🧩 Installing VS Code Remote Containers extension..."
    
    # 3. Install Full Podman VS Code Suite
    extensions=(
        "ms-vscode-remote.remote-containers"
        "ms-azuretools.vscode-docker"
        "redhat.vscode-yaml"
        "vscjava.vscode-java-pack"
    )
    for ext in "${extensions[@]}"; do
        code --install-extension "$ext" --force
    done
else
    echo "⚠️  VS Code 'code' command not found. Please install the Dev Containers extension manually."
fi


# Ensure Docker extension respects Podman path
python3 -c "
import json, os
path = os.path.expanduser('~/Library/Application Support/Code/User/settings.json')
if os.path.exists(path):
    with open(path, 'r') as f: data = json.load(f)
    data['docker.dockerPath'] = 'podman'
    data['dev.containers.dockerPath'] = 'podman'
    with open(path, 'w') as f: json.dump(data, f, indent=4)
"

# 4. Final Smoke Test
echo "🧪 Running smoke test..."
if podman run --rm hello-world >/dev/null 2>&1; then
    echo "⭐⭐⭐ Podman is fully operational! ⭐⭐⭐"
else
    echo "❌ Smoke test failed. Please check your system logs."
    exit 1
fi