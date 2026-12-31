# Build from the repo root: just build-only ai-ubuntu (needs base-ubuntu built or pushed)
FROM cr.hf.co/lu2000luk/boxes:base-ubuntu
ENV PATH=/root/.local/bin:$PATH
RUN curl -fsSL https://deb.nodesource.com/setup_lts.x | bash - \
    && apt-get install -y --no-install-recommends nodejs python3 python3-pip python3-venv
# npm through node: Ubuntu's env, which npm starts with, does not run while the other processor is emulated
RUN node /usr/bin/npm i -g @openai/codex opencode-ai \
    && node /usr/bin/npm i -g --ignore-scripts @earendil-works/pi-coding-agent \
    && node /usr/bin/npm cache clean --force
# Native installers all drop their binary into ~/.local/bin
RUN curl -fsSL https://claude.ai/install.sh | bash \
    && curl -fsSL https://antigravity.google/cli/install.sh | bash \
    && curl -fsSL https://fx.sh/setup.sh | bash
COPY ai-ubuntu/motd.txt /tmp/motd.txt
# this image's motd goes before the base image's
RUN { cat /tmp/motd.txt; [ -z "$(tail -c1 /tmp/motd.txt)" ] || echo; cat /etc/motd; } > /tmp/m && mv /tmp/m /etc/motd && rm /tmp/motd.txt
