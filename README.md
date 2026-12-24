# UNSTABLE SMP

A modded Minecraft Java SMP for collaborative storytelling, role-play, and video recording.

## Server profile

- Minecraft Java Edition: **1.21.11**
- Mod loader: **Fabric**
- Gameplay: Survival / story-focused
- Economy, money, and shop systems: **Not included**
- NPC-style player characters: **Fake Players** mod

## Repository contents

- `MODS.md` — selected mod and compatibility notes
- `server.properties.example` — starter server settings
- `.gitignore` — excludes generated world files and private server settings

## Set up the server

1. Install the Java version required by the selected Minecraft/Fabric server build.
2. Download the Fabric server launcher for Minecraft 1.21.11 from the official Fabric page.
3. Run the server once to generate its files, then stop it.
4. Install the server-side mods listed in `MODS.md` in the server's `mods` folder.
5. Install matching client-side mods for everyone who joins.
6. Copy `server.properties.example` to `server.properties` and adjust it.
7. Read the Minecraft EULA. Set `eula=true` only if you agree to it.
8. Start with a test world and make a backup before recording.

## Important

GitHub stores the project files; it does not keep a Minecraft server running. You still need a computer or a Minecraft hosting provider to run the server.

Keep `online-mode=true` and use the whitelist while testing. Never commit passwords, access tokens, or private player information.

## Official resources

- Fabric server setup: https://www.fabricmc.net/use/server/
- Fake Players mod: https://modrinth.com/mod/fake-players
