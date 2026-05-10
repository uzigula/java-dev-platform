# Use the official Microsoft Dev Container base (Debian-based)
FROM mcr.microsoft.com/devcontainers/base:debian

# Avoid prompts during installation
ENV DEBIAN_FRONTEND=noninteractive

# Install essential build tools
RUN apt-get update && apt-get install -y \
    curl git unzip zip build-essential \
    && apt-get clean

# Switch to the non-root user 'vscode'
USER vscode
WORKDIR /home/vscode

# Install SDKMAN! and specific Java/Build tools
# This mimics your 'setup-mac' logic in a controlled environment
RUN curl -s "https://get.sdkman.io" | bash \
    && bash -c "source $HOME/.sdkman/bin/sdkman-init.sh \
    && sdk install java 21.0.2-tem \
    && sdk install java 17.0.10-tem \
    && sdk install maven \
    && sdk install gradle"

# Ensure SDKMAN is available in every bash session inside the container
RUN echo 'source "$HOME/.sdkman/bin/sdkman-init.sh"' >> $HOME/.bashrc