#!/usr/bin/env sh
# Compile the skin CSS, build the image, and load it into the k3d cluster.
set -e
cd "$(dirname "$0")/.."
TAG="${1:-0.1.0}"
CLUSTER="${K3D_CLUSTER:-micro-dbs}"
LESSC="${LESSC:-lessc}"

"$LESSC" --clean-css="--s1 --advanced" skins/rgtz/styles/styles.less skins/rgtz/styles/styles.min.css
docker build -f rgtz/Dockerfile -t "rgtz/mail-webmail:$TAG" .
k3d image import "rgtz/mail-webmail:$TAG" -c "$CLUSTER"
echo "rgtz/mail-webmail:$TAG loaded into k3d-$CLUSTER"
