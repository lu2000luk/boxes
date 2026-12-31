registry := "cr.hf.co/lu2000luk/boxes"
# base images first: the others build FROM them
images := "base-nix base-alpine base-debian base-ubuntu ai-ubuntu ai-debian ai-nixos build-debian"
aliases := "base=base-nix ai=ai-ubuntu build=build-debian"
# what push builds for: Intel/AMD and ARM machines
platforms := "linux/amd64,linux/arm64"

# Build every image for this machine only, to try it (Dockerfiles COPY from shared/)
build:
    for i in {{images}}; do docker build -f $i/Dockerfile -t {{registry}}:$i -t $i . || exit 1; done
    for a in {{aliases}}; do docker tag {{registry}}:${a#*=} {{registry}}:${a%%=*} && docker tag {{registry}}:${a#*=} ${a%%=*} || exit 1; done

# just build-only base-nix
build-only name:
    docker build -f {{name}}/Dockerfile -t {{registry}}:{{name}} -t {{name}} .

# Docker's own builder makes images for this machine only; this one emulates the other processor
[private]
builder:
    docker buildx inspect boxes >/dev/null 2>&1 || docker buildx create --name boxes --driver docker-container --platform {{platforms}}

# Build every image for all platforms and push it, base images first
push: builder
    for i in {{images}}; do just push-only $i || exit 1; done

# just push-only build-debian (builds on the base image that is pushed)
push-only name: builder
    docker buildx build --builder boxes --platform {{platforms}} --pull -f {{name}}/Dockerfile -t {{registry}}:{{name}} --push .
    for a in {{aliases}}; do if [ ${a#*=} = {{name}} ]; then docker buildx imagetools create -t {{registry}}:${a%%=*} {{registry}}:{{name}} || exit 1; fi; done

full: build push

run name:
    docker run -it --rm {{name}} zsh
