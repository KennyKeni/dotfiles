# Remote T3 Code host. Build from the repository root:
#   docker build -f vps/Dockerfile .
#
# Tools live in /opt so a rebuild replaces them. /home/agent is a volume that
# keeps logins, threads and code.
FROM ghcr.io/astral-sh/uv:latest AS uv

FROM debian:trixie-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    aria2 build-essential ca-certificates curl ffmpeg git jq less libssl-dev \
    locales openssh-client perl pkg-config poppler-utils procps python3 \
    ripgrep stow tini tree unzip xz-utils zsh zstd \
  && sed -i 's/^# *\(en_US.UTF-8\)/\1/' /etc/locale.gen && locale-gen \
  && rm -rf /var/lib/apt/lists/* \
  && useradd --create-home --uid 1000 --shell /bin/zsh agent \
  && install -d -o agent -g agent \
    /opt/cargo /opt/claude /opt/dotfiles /opt/mise /opt/pnpm /opt/rustup /opt/t3

COPY --from=uv /uv /uvx /usr/local/bin/

ENV LANG=en_US.UTF-8 \
    SHELL=/bin/zsh \
    MISE_DATA_DIR=/opt/mise \
    MISE_TRUSTED_CONFIG_PATHS=/opt/dotfiles \
    RUSTUP_HOME=/opt/rustup \
    CARGO_HOME=/opt/cargo \
    PNPM_HOME=/opt/pnpm \
    DISABLE_AUTOUPDATER=1 \
    PATH=/opt/t3/bin:/opt/claude/.local/bin:/opt/pnpm/bin:/opt/mise/shims:/opt/cargo/bin:/usr/local/bin:/usr/bin:/bin

# Debian's /etc/profile resets PATH, which would hide these tools from login shells.
RUN echo "export PATH=\"$PATH\"" > /etc/profile.d/vps-path.sh \
  && curl -fsSL https://mise.run | MISE_INSTALL_PATH=/usr/local/bin/mise sh

USER agent
WORKDIR /home/agent

RUN curl -fsSL https://claude.ai/install.sh | HOME=/opt/claude bash \
  && curl -fsSL https://t3.codes/install.sh \
    | T3CODE_HOME=/opt/t3 T3CODE_INSTALL_BIN_DIR=/opt/t3/bin T3CODE_CHANNEL=nightly sh

# Installed before the full copy so other dotfile edits reuse this slow layer.
COPY --chown=agent:agent stow/mise/.config/mise/config.toml /home/agent/.config/mise/config.toml
RUN mise install --yes && rm -r /home/agent/.config/mise

COPY --chown=agent:agent . /opt/dotfiles
RUN cd /opt/dotfiles && task bootstrap:vps

VOLUME /home/agent
ENTRYPOINT ["tini", "--", "/opt/dotfiles/vps/entrypoint.sh"]
CMD ["t3", "serve"]
