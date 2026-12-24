# Running UNSTABLE SMP

This repository prepares and validates files. GitHub Actions runners are temporary CI machines, **not** a persistent Minecraft host.

## Before the first real server start

1. Use a persistent Minecraft host or a computer you control that can remain online.
2. Install Java 21 for Minecraft 1.21.11.
3. Download the Fabric server files using the official Fabric installer instructions: https://fabricmc.net/use/server/
4. Copy the validated world folder into the server directory and set `level-name=world`.
5. Copy only compatible Fabric 1.21.11 mod JARs into `mods/`.
6. Review `eula.txt` and set `eula=true` only if you personally agree to the Minecraft EULA: https://aka.ms/MinecraftEULA
7. Keep `online-mode=true` and `white-list=true`. Add only players you know and intend to allow.
8. Start with a backup of the world and inspect `logs/latest.log`.

## Memory and performance

The Java heap setting in `scripts/start-server.sh` defaults to 2–4 GB. This is only a Java memory setting; it cannot exceed the physical RAM available on the host. Do not allocate all host RAM to Java. Leave memory for the operating system and other processes.

Start with modest `view-distance` and `simulation-distance` values. Increase them only after observing actual server performance.

## World handling

- Keep the original ZIP as an untouched backup.
- Validate the archive before extracting it.
- Never overwrite the only copy of a world.
- The Google Drive download workflow requires a publicly accessible file ID; do not put passwords, private tokens, or personal account credentials in workflow inputs.
- A workflow artifact is temporary and subject to GitHub's artifact size and retention limits.

## What CI does and does not do

The workflows can download, assemble, and validate server files for testing. They do not provide a continuously running multiplayer server, persistent RAM, or permanent world storage. Use a persistent host for actual gameplay and recording sessions.
