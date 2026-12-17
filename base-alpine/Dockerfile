# Build from the repo root: docker build -f base-alpine/Dockerfile -t base-alpine .
FROM alpine:latest
# apk index is kept on purpose so apk add works without an update
RUN apk update && apk upgrade && apk add zsh curl wget git ca-certificates less nano jq unzip procps iproute2 iputils
COPY shared/zshrc /root/.zshrc
COPY base-alpine/motd.txt /etc/motd
COPY shared/motd.txt /tmp/motd.txt
RUN { [ -z "$(tail -c1 /etc/motd)" ] || echo; cat /tmp/motd.txt; } >> /etc/motd && rm /tmp/motd.txt
WORKDIR /root
CMD ["zsh"]
