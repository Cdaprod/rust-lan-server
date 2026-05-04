FROM steamcmd/steamcmd:ubuntu-22

ENV DEBIAN_FRONTEND=noninteractive
ENV RUST_APP_ID=258550
ENV RUST_DIR=/opt/rust-server

RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    lib32gcc-s1 \
    curl \
    tini \
  && rm -rf /var/lib/apt/lists/* \
  && mkdir -p "${RUST_DIR}"

WORKDIR /opt/rust-server

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 28015/tcp
EXPOSE 28015/udp
EXPOSE 28016/tcp

ENTRYPOINT ["/usr/bin/tini", "--", "/entrypoint.sh"]