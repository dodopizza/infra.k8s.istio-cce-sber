FROM docker.io/istio/pilot:1.29.10-distroless@sha256:32eac852d24a5a5b7ca6805326e306e8ec85fec1a9665a3e83286e7e440d038e

ARG SOURCE_REVISION
LABEL org.opencontainers.image.revision=$SOURCE_REVISION

COPY --chmod=0755 pilot-discovery /usr/local/bin/pilot-discovery
