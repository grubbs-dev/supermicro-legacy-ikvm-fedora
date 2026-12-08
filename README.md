# Legacy Supermicro iKVM on Modern Fedora

A practical workaround for running older Supermicro / ATEN Java-based iKVM consoles on modern Fedora Linux.

## What This Solves

Some older Supermicro BMC interfaces rely on legacy Java technology that no longer works cleanly on modern Linux systems.

Common problems include:

- Java Web Start failures
- Pack200 compression no longer being supported
- plain JAR URLs returning 404
- `Unknown Main-Class`
- repeated connection failures
- bundled helper processes exiting with status 127
- missing `libnsl.so.1`
- microscopic iKVM windows on HiDPI displays

This setup provides a working path using:

- Fedora Toolbox
- Fedora 39 userspace
- Java 8
- manual Pack200 extraction
- `libnsl`
- Xpra for display scaling
- a one-click desktop launcher

## Tested Environment

Host:

- Fedora Workstation
- GNOME on Wayland

Compatibility environment:

- Fedora 39 Toolbox
- OpenJDK 8
- Xpra

## Security Warning

Do not publish:

- `launch.jnlp`
- BMC usernames or passwords
- session tokens
- authentication values
- proprietary Supermicro or ATEN files unless redistribution is explicitly allowed

This repository contains documentation and helper scripts only.

## Infrastructure project boundary

This repository documents a Fedora iKVM compatibility workflow; it is not the source of truth for GrubbsNet, BLACKSITE, or LEVIATHAN infrastructure state. The December 6, 2026 commissioning record is intentionally not reproduced here. In particular, this project must not be used to infer SMART-test completion, a Proxmox upgrade, full BMC hardening, native restore capability, or verified Tailscale connectivity. Keep commissioning evidence, topology, inventory, and operational decisions in the designated infrastructure documentation, without copying private addresses, credentials, keys, or raw diagnostic backups into this public repository.

## Toolbox Setup

Create a Fedora 39 toolbox named `jnlp-fedora39`.

Install these packages inside it:

- `java-1.8.0-openjdk`
- `java-1.8.0-openjdk-devel`
- `libnsl`
- `xpra`
- `strace`
- `binutils`
- `file`
- `unzip`

## Why Java 8 Is Needed

Some legacy Supermicro BMCs only provide Java resources as Pack200 archives ending in `.jar.pack.gz`.

Pack200 support was removed from newer Java versions.

Java 8 still provides `unpack200`, allowing the legacy viewer archives to be extracted manually.

## Hidden stunnel Failure

The legacy ATEN viewer may start successfully but repeatedly fail to connect.

Tracing the application can reveal repeated connections to a temporary localhost port returning `ECONNREFUSED`.

The viewer launches a bundled `stunnel` helper that should listen on that local port.

On modern Fedora, the bundled helper may exit with status 127 because `libnsl.so.1` is missing.

Installing the Fedora `libnsl` package fixes that dependency.

The bundled helper can be checked with:

    ldd stunnel64

## HiDPI Scaling

The legacy viewer may appear extremely small on modern displays.

Xpra provides a useful workaround.

The working scale for this setup is 125%.

Audio should be disabled using:

    --speaker=no
    --microphone=no

## One-Click Launcher

This repository includes:

    scripts/supermicro-ikvm
    desktop/supermicro-ikvm.desktop

The launcher automates:

- starting the Fedora compatibility environment
- cleaning stale Xpra sessions
- launching Xpra
- starting the Java 8 iKVM viewer
- applying 125% scaling
- disabling audio
- cleaning up when the viewer closes

## Known Limitation

The downloaded `launch.jnlp` may contain temporary session credentials.

When it expires:

1. Log into the BMC web interface.
2. Download a fresh `launch.jnlp`.
3. Start the launcher again.

## Troubleshooting

### Pack200 unsupported

Use Java 8.

### Viewer cannot find KVMMain

Verify that your local `iKVM.jar` exists and that the launcher points to the correct directory.

### Repeated localhost connection failures

Check the bundled stunnel helper and its shared-library dependencies.

### Missing libnsl.so.1

Install the Fedora `libnsl` package inside the compatibility toolbox.

### Window is too small

Use Xpra with 125% desktop scaling.

### Loud or unwanted audio

Disable speaker and microphone forwarding in Xpra.

## License

The scripts and documentation in this repository are licensed under the MIT License.

No proprietary Supermicro or ATEN software is included.
