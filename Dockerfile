FROM --platform=$BUILDPLATFORM golang:1.27.5@sha256:4e7a11d248b16260caa034237b6215aeafa85cb8014fd8617b09f3456fd332ad AS gobuilder
WORKDIR /src/little-vm-helper
COPY . .
ARG TARGETARCH
RUN TARGET_ARCH=$TARGETARCH make little-vm-helper

FROM busybox@sha256:850f8d5ddea5167d5818f023fbbf809d9dcffc9d3c844e597e26b27b401ab7d5
COPY --from=gobuilder /src/little-vm-helper/lvh /usr/bin/lvh
