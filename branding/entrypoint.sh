#!/bin/sh
set -eu

custom=${GITEA_CUSTOM:-/data/gitea}
mkdir -p "$custom/templates/user/auth" "$custom/public/assets/saashup-branding"
cp /opt/saashup-branding/oauth_container.tmpl "$custom/templates/user/auth/oauth_container.tmpl"
cp /opt/saashup-branding/home.tmpl "$custom/templates/home.tmpl"
cp /opt/saashup-branding/branding.js /opt/saashup-branding/branding.css /opt/saashup-branding/saashup-logo.svg /opt/saashup-branding/manrope-latin.woff2 "$custom/public/assets/saashup-branding/"
printf '%s' "${FORGE_BRANDING_PROFILE:-}" > "$custom/public/assets/saashup-branding/profile.txt"
printf '%s' "${SAASHUP_PUBLIC_URL:-}" > "$custom/public/assets/saashup-branding/saashup-url.txt"
# Do not keep a previous profile's data if SaaShup cannot be reached.
printf '{}' > "$custom/public/assets/saashup-branding/config.json"
if [ -n "${FORGE_BRANDING_PROFILE:-}" ]; then
  config_url="${SAASHUP_INTERNAL_URL:-http://saashup:1880}"
  if curl --fail --silent --show-error --connect-timeout 2 --max-time 5 "${config_url%/}/config" -o "$custom/public/assets/saashup-branding/config.tmp"; then
    mv "$custom/public/assets/saashup-branding/config.tmp" "$custom/public/assets/saashup-branding/config.json"
  else
    echo 'SaaShup branding unavailable; using the default.' >&2
  fi
fi
exec /usr/bin/entrypoint "$@"
