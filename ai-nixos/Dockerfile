# Build from the repo root: just build-only ai-nixos (needs base-nix built or pushed)
FROM cr.hf.co/lu2000luk/boxes:base-nix
ENV NIXPKGS_ALLOW_UNFREE=1 PATH=/root/.local/bin:$PATH
# nixpkgs builds, because prebuilt glibc binaries can't find a loader on Nix
# filter-syscalls off for this step: Nix's seccomp filter does not load while the other processor is emulated
RUN export NIX_CONFIG='filter-syscalls = false' && nix-env -iA nixpkgs.claude-code nixpkgs.codex nixpkgs.opencode nixpkgs.pi-coding-agent \
    nixpkgs.antigravity-cli nixpkgs.python3 nixpkgs.nodejs \
    && nix-collect-garbage -d
# fx isn't in nixpkgs (nixpkgs' fx is a JSON viewer); its binary is static, so the installer works
RUN curl -fsSL https://fx.sh/setup.sh | bash
COPY ai-nixos/motd.txt /tmp/motd.txt
# this image's motd goes before the base image's
RUN { cat /tmp/motd.txt; [ -z "$(tail -c1 /tmp/motd.txt)" ] || echo; cat /etc/motd; } > /tmp/m && mv /tmp/m /etc/motd && rm /tmp/motd.txt
