FROM lmsysorg/sglang:dev

# Create non-root user with specified UID and GID
# NOTE: Replace with your own UID and GID. This is a workaround from https://github.com/microsoft/vscode-remote-release/issues/49#issuecomment-489060908.
ARG HOST_UID=1003
ARG HOST_GID=1003
# Ensure a "devuser" exists with the given UID/GID. The base image may already
# have a user/group occupying these IDs, so reuse and rename them if present
# rather than failing. VS Code's "updateRemoteUserUID": true reconciles these
# with the host at container-create time.
RUN set -eux; \
    if getent group $HOST_GID >/dev/null; then \
        groupmod -n devuser "$(getent group $HOST_GID | cut -d: -f1)"; \
    else \
        groupadd -g $HOST_GID devuser; \
    fi; \
    if getent passwd $HOST_UID >/dev/null; then \
        usermod -l devuser -g $HOST_GID -s /bin/zsh \
            "$(getent passwd $HOST_UID | cut -d: -f1)"; \
        usermod -d /home/devuser -m devuser; \
    else \
        useradd -m -u $HOST_UID -g $HOST_GID -s /bin/zsh devuser; \
    fi

# Give devuser sudo access
RUN apt-get update && apt-get install -y sudo && \
    echo "devuser ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/devuser && \
    rm -rf /var/lib/apt/lists/* && \
    apt-get clean

# Set up oh-my-zsh for devuser
RUN cp -r /root/.oh-my-zsh /home/devuser/.oh-my-zsh && \
    cp /root/.zshrc /home/devuser/.zshrc && \
    sed -i 's|/root/.oh-my-zsh|/home/devuser/.oh-my-zsh|g' /home/devuser/.zshrc && \
    chown -R devuser:devuser /home/devuser/

# Set workspace directory and ownership
WORKDIR /sgl-workspace/sglang
RUN chown -R devuser:devuser /sgl-workspace

# Switch to devuser
USER devuser

# Install uv
RUN curl -LsSf https://astral.sh/uv/install.sh | sh

# Install rust
RUN curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
