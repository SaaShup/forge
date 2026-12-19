FROM codeberg.org/forgejo/forgejo:15.0.14

COPY branding/ /opt/saashup-branding/
ENTRYPOINT ["/bin/sh", "/opt/saashup-branding/entrypoint.sh"]
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD ["/bin/sh", "/opt/saashup-branding/healthcheck.sh"]

LABEL prometheus_address="forgejo:3000" \
      prometheus_scrape="true" \
      prometheus_path="/metrics"

# Defaults shared by SaaShup installations. Host-specific URLs, OIDC settings,
# and secrets are supplied at deployment time.
ENV USER_UID=1000 \
    USER_GID=1000 \
    DISABLE_SSH=true \
    FORGEJO__server__DISABLE_SSH=true \
    FORGEJO__server__HTTP_PORT=3000 \
    FORGEJO__database__DB_TYPE=sqlite3 \
    FORGEJO__database__PATH=/data/gitea/forge.db \
    FORGEJO__security__INSTALL_LOCK=true \
    FORGEJO__security__SECRET_KEY_URI=file:/data/forge-secrets/key \
    FORGEJO__security__COOKIE_REMEMBER_NAME=forge_remember \
    FORGEJO__session__COOKIE_NAME=forge_session \
    FORGEJO__session__COOKIE_SECURE=true \
    FORGEJO__service__REQUIRE_SIGNIN_VIEW=false \
    FORGEJO__service__ENABLE_INTERNAL_SIGNIN=false \
    FORGEJO__service__ENABLE_BASIC_AUTHENTICATION=false \
    FORGEJO__service__DISABLE_REGISTRATION=false \
    FORGEJO__service__ALLOW_ONLY_EXTERNAL_REGISTRATION=true \
    FORGEJO__service__SHOW_REGISTRATION_BUTTON=false \
    FORGEJO__service__REQUIRE_EXTERNAL_REGISTRATION_PASSWORD=false \
    FORGEJO__openid__ENABLE_OPENID_SIGNIN=false \
    FORGEJO__openid__ENABLE_OPENID_SIGNUP=false \
    FORGEJO__oauth2_client__ENABLE_AUTO_REGISTRATION=true \
    FORGEJO__oauth2_client__USERNAME=email \
    FORGEJO__oauth2_client__ACCOUNT_LINKING=disabled \
    FORGEJO__repository__DEFAULT_PRIVATE=public \
    FORGEJO__repository__FORCE_PRIVATE=false \
    FORGEJO__metrics__ENABLED=true \
    FORGEJO__packages__ENABLED=true
