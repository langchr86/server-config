#!/bin/bash -e

SCRIPT_DIR="$( cd "$(dirname "$0")" ; pwd -P )"
cd "${SCRIPT_DIR}"

IMAGE_NAME="bitwarden_backup"

function remove_image {
  docker rmi ${IMAGE_NAME}
}
trap remove_image EXIT

docker build --tag "${IMAGE_NAME}" .
# start container only and execute commands by hand
docker run --rm -it --volume bitwarden_data:/data --volume {{ bw_restore_folder }}:/restore "${IMAGE_NAME}" /bin/bash
