# UNSTABLE SMP — Mod list

Minecraft Java **1.21.11** · **Fabric** · Survival · No economy or shop systems.

This repository documents the safe base setup. Add only releases explicitly marked for Minecraft 1.21.11 and Fabric.

## Core setup

| Mod | Purpose | Install side | Status |
|---|---|---|---|
| Fabric API | Common dependency for many Fabric mods | Server + clients | Required when a selected mod depends on it; match the 1.21.11 release |
| Simple Voice Chat | Proximity voice for recording and role-play | Server + clients | A Fabric 1.21.11 build is listed on Modrinth |
| Fake Players | Player-like characters for scenes | Server; clients if required by its release | Keep the exact 1.21.11 Fabric release and follow its dependency notes |
| Lithium | General server performance improvements | Server | Add only after confirming a 1.21.11 Fabric release |
| FerriteCore | Memory-use optimization | Server; client support depends on release | Add only after confirming a 1.21.11 Fabric release |

## Links

- Simple Voice Chat: https://modrinth.com/mod/simple-voice-chat
- Fabric API: https://modrinth.com/mod/fabric-api
- Lithium: https://modrinth.com/mod/lithium
- FerriteCore: https://modrinth.com/mod/ferrite-core
- Fake Players: https://modrinth.com/mod/fake-players
- Fabric server setup: https://www.fabricmc.net/use/server/

## Installation checklist

1. Install the Fabric server for Minecraft 1.21.11.
2. Download only the matching Fabric 1.21.11 builds of the mods above.
3. Put server-side JARs in the server `mods/` directory.
4. Give players the matching client-side mods when the mod page requires them.
5. Start a disposable test world and inspect `logs/latest.log` for missing dependencies or version mismatches.
6. For Simple Voice Chat, make sure the host allows its UDP voice-chat port; the default is 24454.
7. Back up the world before recording sessions.

## Not included

This starter setup intentionally excludes weapon and large-explosion add-ons. They are not needed for the base SMP, and can make a test server unstable.

## Important compatibility note

A mod's project page is not proof that every release supports this exact Minecraft version. Check the individual release page for **Minecraft 1.21.11 + Fabric** before downloading. Do not mix Fabric, Forge, and NeoForge files.
