# Build from the repo root: docker build -f base-ubuntu/Dockerfile -t base-ubuntu .
FROM ubuntu:latest
ENV DEBIAN_FRONTEND=noninteractive
# apt lists are kept on purpose so apt-get install works without an update
RUN apt-get update && apt-get upgrade -y && apt-get install -y --no-install-recommends \
    zsh curl wget git ca-certificates less nano jq unzip procps iproute2 iputils-ping
COPY shared/zshrc /root/.zshrc
COPY base-ubuntu/motd.txt /etc/motd
COPY shared/motd.txt /tmp/motd.txt
RUN { [ -z "$(tail -c1 /etc/motd)" ] || echo; cat /tmp/motd.txt; } >> /etc/motd && rm /tmp/motd.txt
WORKDIR /root
CMD ["zsh"]
