#!/bin/sh
set -eu

# It is important to use the paths below because those are the only ones accepted by AppArmor.
# The allowed paths are at the end of the profile file: sudo tail -n 20 /etc/apparmor.d/mosquitto
CONFIG="/etc/mosquitto/mosquitto.conf"
PASSFILE="/etc/mosquitto/conf.d/passwordfile"

echo "generate: ${PASSFILE}"
mkdir -p /etc/mosquitto/conf.d/
mosquitto_passwd -c -b "${PASSFILE}" "mqtt" "mqtt"
chown mosquitto:mosquitto "${PASSFILE}"
chmod 0600 "${PASSFILE}"

echo "start config: ${CONFIG}"
mosquitto -c "${CONFIG}"
