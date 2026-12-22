#!/bin/sh
set -e

HOST=$1
IP=$2
if [ -z "${HOST}" ]; then
    echo "Usage: $0 hostname [ip]"
    exit 1
fi
IP=$(echo "${IP:-$HOST}" | tr -d '[]')

rsync -vrt --delete-excluded -f "+ site/${HOST}.toml" -f "- site/*" nixos/ root@${IP}:/etc/nixos
ssh root@${IP} "HOST=${HOST} nixos-rebuild switch --no-reexec --show-trace"
