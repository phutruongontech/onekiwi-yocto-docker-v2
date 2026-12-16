#!/bin/bash

DOCKER_IMAGE_TAG="nxp-yocto"
DOCKER_USER="onekiwi"
DOCKER_WORKDIR="/home/${DOCKER_USER}/yocto"
YOCTO_NAME=""

usage() {
  cat <<EOF
Example :
  $ $0 stm32mp13-6.1
  $ $0 rzv2l-3.0.6-update4
  $ $0 rzv2l-3.0.7-update3
  $ $0 rzv2h-v5.20
  $ $0 rzv2h-v6.0
  $ $0 som_v2h-v6.0
  $ $0 luckfox-pico
  $ $0 nxp-ls1012a-openwrt
EOF
}

./setup-docker.sh

case "$1" in
    rzv2l-3.0.6-update4|rzv2l-3.0.7-update3)
        YOCTO_NAME="yocto-$1"
        ;;
    stm32mp13-6.1)
        YOCTO_NAME="yocto-$1"
        ;;
    rzv2h-v5.20)
        YOCTO_NAME="yocto-$1"
        ;;
    rzv2h-v6.0)
        YOCTO_NAME="yocto-$1"
        ;;
    som_v2h-v6.0)
        YOCTO_NAME="yocto-$1"
 	;;	
    nxp-ls1012a-openwrt)
        YOCTO_NAME=$1
        ;;
    luckfox-pico)
        YOCTO_NAME=$1
        ;;
    *)
        usage
        exit 0
        ;;
esac

# NXP branch: dedicated image + persistent container (no --rm)
DOCKER_CONTAINER="nxp-yocto"

if [ -n "$(docker ps -aq -f name=^${DOCKER_CONTAINER}$)" ]; then
    echo "container ${DOCKER_CONTAINER} already exists, attaching"
    docker start -ai ${DOCKER_CONTAINER}
    exit 0
fi

docker run -it \
    --name=${DOCKER_CONTAINER} \
    --volume $(pwd)/${YOCTO_NAME}:${DOCKER_WORKDIR} \
    "${DOCKER_IMAGE_TAG}"
