#!/bin/bash
set -euo pipefail

if [[ ${CONTAINER_APP_ROOT:-} != /* || ! -d ${CONTAINER_APP_ROOT:-} ]]; then
  echo 'Set CONTAINER_APP_ROOT to an existing directory on the disk you use for container images.' >&2
  exit 1
fi
if [[ $CONTAINER_APP_ROOT == /Volumes/* && $(stat -Lf %d "$CONTAINER_APP_ROOT") == "$(stat -f %d /Volumes)" ]]; then
  echo "Mount the configured storage volume before building: $CONTAINER_APP_ROOT" >&2
  exit 1
fi

if ! status=$(container system status); then
  container system start --app-root "$CONTAINER_APP_ROOT" --enable-kernel-install
  status=$(container system status)
fi
active_root=$(sed -n 's/^application data root: //p' <<<"$status")
if [[ -z $active_root || ! "$active_root" -ef "$CONTAINER_APP_ROOT" ]]; then
  echo "Apple Container is using '${active_root:-unknown}'. Requested store: '$CONTAINER_APP_ROOT'." >&2
  exit 1
fi

cd "$(dirname "$0")/.."
# Keep images for different copies of the template independent.
project_id=$(pwd -P | shasum -a 256 | cut -c1-16)
image="nextjs-template:local-$project_id"
container build --tag "$image" .
host_port=${HOST_PORT:-3000}
echo "Open http://localhost:$host_port"
exec container run --rm --publish "127.0.0.1:$host_port:3000" "$image"
