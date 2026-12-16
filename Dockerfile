# tooler: HTML overview of tool versions and available updates

FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e

LABEL org.opencontainers.image.title="tooler"
LABEL org.opencontainers.image.description="HTML overview of tool versions and available updates"
LABEL org.opencontainers.image.vendor="tuxpeople"
LABEL org.opencontainers.image.source="https://github.com/tuxpeople/tooler"

# hadolint ignore=DL3018
RUN apk upgrade --no-cache && \
    apk add --no-cache ca-certificates curl jq yq && \
    adduser -D -u 1000 -h /config tooler

# /config: config.yaml (example included), /defaults: HTML header/footer,
# /output: index.html (mount a writable volume with a read-only root)
COPY --chown=root:root root/ /
RUN chown tooler:tooler /output

USER 1000
WORKDIR /output

# Runs once and exits, e.g. as a Kubernetes CronJob
ENTRYPOINT ["/app/tooler.sh"]
