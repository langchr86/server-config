#!/bin/bash -e

SCRIPT_DIR="$( cd "$(dirname "$0")" ; pwd -P )"
cd "${SCRIPT_DIR}"

IMAGE_NAME="bitwarden_backup"

function remove_image {
  docker rmi ${IMAGE_NAME}
}
trap remove_image EXIT

docker build --tag "${IMAGE_NAME}" .
# /data needs to be writable for sqlite3 .backup to work
docker run --rm --volume bitwarden_data:/data --volume {{ bw_backup_folder }}:/backup "${IMAGE_NAME}"
