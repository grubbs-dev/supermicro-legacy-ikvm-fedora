# Legacy Supermicro IPMI / iKVM Recovery Notes

## Working Local Directory

~/supermicro-ikvm

Do not confuse this with ~/legacy-ikvm.

## Compatibility Environment

Toolbox:

jnlp-fedora39

Required packages:

- java-1.8.0-openjdk
- java-1.8.0-openjdk-devel
- libnsl
- xpra

## Root Cause Found

The legacy ATEN viewer launches a bundled stunnel64 helper.

On modern Fedora, that helper failed with:

error while loading shared libraries: libnsl.so.1

It exited with status 127.

The Java viewer then repeatedly attempted to connect to a dynamically selected localhost port and received ECONNREFUSED.

Installing libnsl fixed the helper and allowed the iKVM console to connect successfully.

## Display Scaling

The legacy viewer is extremely small on modern displays.

The working solution is Xpra with 125% desktop scaling.

Audio should be disabled with:

--speaker=no
--microphone=no

## One-Click Launcher

Host launcher:

~/.local/bin/supermicro-ikvm

Desktop launcher:

~/.local/share/applications/supermicro-ikvm.desktop

## If Authentication Stops Working

Download a fresh launch.jnlp from the BMC web interface.

The JNLP file may contain temporary session credentials and should never be published.

## Important Local Files

The working viewer files are stored under:

~/supermicro-ikvm

The repository intentionally does not contain proprietary Supermicro or ATEN binaries.
