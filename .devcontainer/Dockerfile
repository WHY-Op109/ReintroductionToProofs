FROM mcr.microsoft.com/devcontainers/javascript-node:26-bookworm

# Install the game server release matching the Lean toolchain. It finds the game as a
# sibling folder in `/workspaces`, which only root can write to.
COPY lean-toolchain /tmp/lean-toolchain
RUN git clone --depth 1 --branch "$(cut -d: -f2 /tmp/lean-toolchain)" https://github.com/leanprover-community/lean4game.git /workspaces/leangame \
  && chown -R node:node /workspaces/leangame

USER node

# the browser for the tests of the game server is not needed
RUN cd /workspaces/leangame && CYPRESS_INSTALL_BINARY=0 npm ci && npm cache clean --force

# install elan and the Lean toolchain of the game
RUN curl https://elan.lean-lang.org/elan-init.sh -sSf \
  | sh -s -- -y --default-toolchain "$(cat /tmp/lean-toolchain)"
ENV PATH="/home/node/.elan/bin:${PATH}"
