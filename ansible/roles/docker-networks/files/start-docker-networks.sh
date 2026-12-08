#!/usr/bin/env bash
set -euo pipefail

networks=(
  actual_caddy_net
  adguard_homepage_net
  bitwarden_caddy_net
  homeassistant_caddy_net
  homepage_caddy_net
  jellyfin_caddy_net
  jellyfin_homepage_net
  mosquitto_homeassistant_net
  seerr_caddy_net
  vikunja_caddy_net
)

for network in "${networks[@]}"; do
  if ! /usr/bin/docker network inspect "$network" >/dev/null 2>&1; then
    /usr/bin/docker network create "$network"
  fi
done
