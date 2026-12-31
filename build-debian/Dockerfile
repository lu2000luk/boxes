# Build from the repo root: just build-only build-debian (needs base-debian built or pushed)
FROM cr.hf.co/lu2000luk/boxes:base-debian
ENV PATH=/root/.cargo/bin:/usr/local/go/bin:/root/go/bin:$PATH
RUN curl -fsSL https://deb.nodesource.com/setup_lts.x | bash - \
    && apt-get install -y --no-install-recommends build-essential nodejs python3 python3-pip python3-venv python3-dev
RUN curl -fsSL https://sh.rustup.rs | sh -s -- -y --default-toolchain stable --profile minimal -c rustfmt,clippy
# Latest Go from go.dev (Debian's golang-go lags behind)
RUN v=$(curl -fsSL 'https://go.dev/VERSION?m=text' | head -1) \
    && curl -fsSL "https://go.dev/dl/$v.linux-$(dpkg --print-architecture).tar.gz" | tar -C /usr/local -xz
RUN curl -fsSL https://fx.sh/setup.sh | bash
ENV PATH="/root/.local/bin:$PATH"
COPY build-debian/motd.txt /tmp/motd.txt
# this image's motd goes before the base image's
RUN { cat /tmp/motd.txt; [ -z "$(tail -c1 /tmp/motd.txt)" ] || echo; cat /etc/motd; } > /tmp/m && mv /tmp/m /etc/motd && rm /tmp/motd.txt
