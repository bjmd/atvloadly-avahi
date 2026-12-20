# Avahi for atvloadly on the nuc: browses for Apple TVs over mDNS so atvloadly
# can find them. Browse-only on eth0, so it coexists with Scrypted's mDNS
# responder. Runs with host networking.
FROM docker.io/library/alpine:3.22.8

RUN apk add --no-cache avahi dbus \
 && rm -f /etc/avahi/services/*.service \
 && sed -i \
      -e 's/^#\?allow-interfaces=.*/allow-interfaces=eth0/' \
      -e 's/^#\?disable-publishing=.*/disable-publishing=yes/' \
      /etc/avahi/avahi-daemon.conf

COPY --chmod=0755 start.sh /usr/local/bin/start.sh

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
    CMD ["avahi-daemon", "--check"]

ENTRYPOINT ["/usr/local/bin/start.sh"]
