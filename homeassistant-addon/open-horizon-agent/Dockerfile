FROM ghcr.io/home-assistant/base:latest

# Install requirements for Open Horizon Agent
RUN \
  apk add --no-cache \
    bash \
    curl \
    docker-cli \
    jq \
    sudo \
    systemctl

# Copy data for add-on
COPY run.sh /
RUN chmod a+x /run.sh

CMD [ "/run.sh" ]
