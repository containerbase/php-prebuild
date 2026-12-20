#--------------------------------------
# Ubuntu flavor
#--------------------------------------
ARG DISTRO=resolute

#--------------------------------------
# base images
#--------------------------------------
FROM ghcr.io/containerbase/ubuntu:22.04@sha256:f8094bc50f643efc04935a4bc01e4050c7e117cfaefc6653c8215aa876f7762f AS build-jammy
FROM ghcr.io/containerbase/ubuntu:24.04@sha256:541f4bc68ba6724c7bbf055e3f8e9fd1be134f690a5521a22e7904249ed82f09 AS build-noble
FROM ghcr.io/containerbase/ubuntu:26.04@sha256:a8417def3fc37c2d8cf513fe69ef871d415a45a27847779fae461c5047710edd AS build-resolute


#--------------------------------------
# builder images
#--------------------------------------
FROM build-${DISTRO} AS builder

ARG APT_PROXY

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

COPY bin /usr/local/bin

RUN install-builder.sh
