# Build from the repo root: docker build -f base-nix/Dockerfile -t base-nix .
FROM nixos/nix:latest
# Channel update fetches the latest nixpkgs so nix-env -iA nixpkgs.<pkg> is current.
# curl, wget, git-minimal and less ship with the image; -iA by attribute replaces them
# with the channel's version (nix-env -u matched curl by name to a build without bin/).
# filter-syscalls off for this step: Nix's seccomp filter does not load while the other processor is emulated
RUN export NIX_CONFIG='filter-syscalls = false' && nix-channel --update && nix-env -iA nixpkgs.curl nixpkgs.wget nixpkgs.gitMinimal nixpkgs.less nixpkgs.zsh nixpkgs.nano nixpkgs.jq nixpkgs.unzip nixpkgs.procps nixpkgs.iproute2 \
    && nix-collect-garbage -d
COPY shared/zshrc /root/.zshrc
COPY base-nix/motd.txt /etc/motd
COPY shared/motd.txt /tmp/motd.txt
RUN { [ -z "$(tail -c1 /etc/motd)" ] || echo; cat /tmp/motd.txt; } >> /etc/motd && rm /tmp/motd.txt
WORKDIR /root
CMD ["zsh"]
