#!/usr/bin/env bash

set -euo pipefail

TOOLBOX="jnlp-fedora39"

if ! toolbox list | grep -q "$TOOLBOX"; then
    toolbox create --release 39 "$TOOLBOX"
fi

toolbox run -c "$TOOLBOX" bash -lc '
sudo dnf install -y   java-1.8.0-openjdk   java-1.8.0-openjdk-devel   libnsl   xpra   strace   binutils   file   unzip
'

echo
echo "Compatibility toolbox setup complete."
echo "Place your extracted legacy viewer files in ~/supermicro-ikvm."
