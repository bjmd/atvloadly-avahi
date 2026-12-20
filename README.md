# atvloadly-avahi

Avahi for [atvloadly](https://github.com/bitxeno/atvloadly): browses for Apple
TVs over mDNS so atvloadly can find them. Browse-only on `eth0`, so it
coexists with another mDNS responder on the same host (Scrypted's, here).

Run it with host networking, and share `/run/dbus` and `/run/avahi-daemon`
with atvloadly:

```yaml
services:
  atvloadly-avahi:
    image: ghcr.io/bjmd/atvloadly-avahi:sha-<commit>
    network_mode: host
    restart: unless-stopped
    volumes:
      - atvloadly-dbus:/run/dbus
      - atvloadly-avahi:/run/avahi-daemon
```

## Image

`.github/workflows/image.yml` builds `linux/amd64` and pushes to
`ghcr.io/bjmd/atvloadly-avahi`: `sha-<short commit>` on every push to `main`,
and `X.Y.Z`/`X.Y` for `v*` tags. Pull requests build without pushing.
Deployments pin one of those tags, never `latest`.
