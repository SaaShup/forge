# Forgejo Docker image for SaaShup

Build the image locally with:

```sh
docker build -t saashup/forgejo:15.0.13 ./forge
```

## Healthcheck

Docker checks Forgejo’s health endpoint every 30 seconds, using the configured
`FORGEJO__server__HTTP_PORT` and any path in `FORGEJO__server__ROOT_URL`. The
container has 60 seconds to start before failures count toward its health status.

## Login branding

The login and home pages use the SaaShup website's logo, font and palette, and the Keycloak sign-in
button displays “Sign in”. To use the name, welcome text,
and primary color of a visible SaaShup profile, set
`FORGE_BRANDING_PROFILE` to its exact profile name. The container reads the
public `/config` endpoint at startup from `http://saashup:1880`; set
`SAASHUP_INTERNAL_URL` if the internal address differs. Forge and SaaShup must
share a network. If the profile or endpoint is unavailable, the default label
is retained. Profile images are loaded from the browser's current origin;
set `SAASHUP_PUBLIC_URL` if SaaShup is on a different public origin. If a logo
is unavailable the built-in logo remains. Restart Forge to pick up
branding changes. The authentication source and OAuth callback remain unchanged.
The upstream OAuth and home template overrides should be reviewed whenever Forgejo is upgraded.

## Renovate

Like the SaaShup Traefik image, this directory includes a Renovate configuration
for conventional dependency-update branches and a two-day minimum release age.
It takes effect when the directory is used as the root of a repository with
Renovate enabled.
