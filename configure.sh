#!/bin/bash
RED='\033[1;31m'
CYAN='\033[1;96m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
NC='\033[0m'

info() {
    echo -e "[$(date "+%d %b %Y %H:%M:%S")] ${CYAN}$1${NC}"
}

success() {
    echo -e "[$(date "+%d %b %Y %H:%M:%S")] ${GREEN}$1${NC}"
}

warn() {
    echo -e "[$(date "+%d %b %Y %H:%M:%S")] ${YELLOW}$1${NC}"
}

error() {
    echo -e "[$(date "+%d %b %Y %H:%M:%S")] ${RED}$1${NC}"
}

set -e

info " Configuring HAproxy Relay!"

set +e
command -v haproxy 1>/dev/null

if [[ $? -ne 0 ]]; then
    error "HAproxy is not installed"
    info "Tip: Install HAproxy, for example on Debian-like run \"sudo apt install haproxy\""
    exit 1
fi

set -e

if [[ ! -f secrets.env ]]; then
    error "secrets.env file should be present"
    info "Tip: run \"cp example.env secrets.env\" and fill with your own values"
    exit 1
fi

info "Generating config..."

source ./secrets.env
export LISTEN_PORT=$LISTEN_PORT
export VLESS_HOST=$VLESS_HOST 
export VLESS_PORT=$VLESS_PORT 

envsubst < ./haproxy.cfg.tpl > haproxy.cfg
sudo mv ./haproxy.cfg /etc/haproxy/haproxy.cfg
rm -f haproxy.cfg

info "Restarting systemd unit..."

sudo systemctl restart haproxy

success " HAproxy Relay successfully configured!"
