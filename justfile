registry := "cr.hf.co/lu2000luk/boxes"
# base images first: the others build FROM them
images := "base-nix base-alpine base-debian base-ubuntu ai-ubuntu ai-debian ai-nixos build-debian"
aliases := "base=base-nix ai=ai-ubuntu build=build-debian"

# Build every image from the repo root (Dockerfiles COPY from shared/)
build:
    for i in {{images}}; do docker build -f $i/Dockerfile -t {{registry}}:$i -t $i . || exit 1; done
    for a in {{aliases}}; do docker tag {{registry}}:${a#*=} {{registry}}:${a%%=*} && docker tag {{registry}}:${a#*=} ${a%%=*} || exit 1; done

# just build-only base-nix
build-only name:
    docker build -f {{name}}/Dockerfile -t {{registry}}:{{name}} -t {{name}} .

push:
    for i in {{images}}; do docker push {{registry}}:$i || exit 1; done
    for a in {{aliases}}; do docker push {{registry}}:${a%%=*} || exit 1; done

full: build push

run name:
    docker run -it --rm {{name}} zsh
