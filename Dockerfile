FROM tailscale/tailscale:v1.106.6@sha256:b6f00ab1c0a8423591e587847c58ac21f64c043fc644a161a7f85791dbd94f45

# Install rsync, ping, ssh client, bash in Alpine
RUN apk add --no-cache \
    rsync \
    iputils \
    openssh-client \
    bash \
    curl

# Copy and use universal entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
