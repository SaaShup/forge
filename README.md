# Forgejo Docker image for SaaShup

Build the image locally with:

```sh
docker build -t saashup/forgejo:15.0.13 ./forge
```

The image preserves the upstream Forgejo entrypoint and contains the common
configuration from `install-githup-with-metrics.1.sh`. Domain-specific URLs,
Keycloak configuration and credentials, the encryption key, Docker labels,
volume migration, Paashup registry registration and the Grafana dashboard remain
deployment-time responsibilities. The installer still uses the upstream image
until a custom image is published and the installer is updated to use it.

The database, cookie and secret paths intentionally retain their existing names
so that installations using the current data volume remain compatible.

## Renovate

Like the SaaShup Traefik image, this directory includes a Renovate configuration
for conventional dependency-update branches and a two-day minimum release age.
It takes effect when the directory is used as the root of a repository with
Renovate enabled.
