# Build from the repo root: just build-only ai-debian (needs base-debian built or pushed)
FROM cr.hf.co/lu2000luk/boxes:base-debian
ENV PATH=/root/.local/bin:$PATH
RUN curl -fsSL https://deb.nodesource.com/setup_lts.x | bash - \
    && apt-get install -y --no-install-recommends nodejs python3 python3-pip python3-venv
RUN npm i -g @openai/codex opencode-ai \
    && npm i -g --ignore-scripts @earendil-works/pi-coding-agent \
    && npm cache clean --force
# Native installers all drop their binary into ~/.local/bin
RUN curl -fsSL https://claude.ai/install.sh | bash \
    && curl -fsSL https://antigravity.google/cli/install.sh | bash \
    && curl -fsSL https://fx.sh/setup.sh | bash
COPY ai-debian/motd.txt /tmp/motd.txt
# this image's motd goes before the base image's
RUN { cat /tmp/motd.txt; [ -z "$(tail -c1 /tmp/motd.txt)" ] || echo; cat /etc/motd; } > /tmp/m && mv /tmp/m /etc/motd && rm /tmp/motd.txt
