# UNSTABLE SMP

A modded Minecraft Java SMP for collaborative storytelling, role-play, and video recording.

## Server profile

- Minecraft Java Edition: **1.21.11**
- Mod loader: **Fabric**
- Gameplay: Survival / story-focused
- Economy, money, and shop systems: **Not included**
- Player-like characters: **Fake Players** (verify the matching release and dependencies)

## Repository files

- `MODS.md` — base mod list, install sides, and compatibility checklist
- `MAP.md` — selected UNSTABLE FULL MAP world and safe integration checklist
- `server.properties.example` — starter server settings
- `CLIENT_SETUP.md` — instructions for players joining the SMP
- `.github/workflows/validate.yml` — checks repository setup files (does not host Minecraft)

## Set up the server

1. Install the Java version required by the selected Minecraft/Fabric server build.
2. Download the Fabric server launcher for Minecraft 1.21.11 from the official Fabric page.
3. Run the server once to generate its files, then stop it.
4. Install the matching server-side mods listed in `MODS.md` in the server's `mods` folder.
5. Install matching client-side mods for everyone who joins.
6. Copy `server.properties.example` to `server.properties` and adjust it.
7. Read the Minecraft EULA. Set `eula=true` only if you agree to it.
8. Start with a test world and make a backup before recording.

## Hosting note

GitHub Actions can validate or package project files, but its runners are temporary. **This workflow does not run a persistent Minecraft server.** Use a computer or a Minecraft hosting provider for a server that players can join continuously.

Keep `online-mode=true` and use the whitelist while testing. Never commit passwords, access tokens, private IP details, or private player information.

## Official resources

- Fabric server setup: https://www.fabricmc.net/use/server/
- Fabric API: https://modrinth.com/mod/fabric-api
- Simple Voice Chat: https://modrinth.com/mod/simple-voice-chat
