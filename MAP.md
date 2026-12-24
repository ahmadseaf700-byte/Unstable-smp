# UNSTABLE SMP — World map

## Selected world

**UNSTABLE FULL MAP MORE UPDATES COMING** by **unstable mapper** on Planet Minecraft.

Project page: https://www.planetminecraft.com/project/unstable-full-map-more-updates-coming/

The creator's page lists locations/builds including CoinMonkes Shop, Tavern, CinderCrest Base, Parrot & Wifies Base (S1), Null Prison, Dark Forest, Bandit Cave, Manes Tree, Spoke's Base, Jaden's Castle, Wemmbu Civ, Bat Base Void, and Zam Empire.

## Important notes before using it

- This is a community-made recreation, not an official Mojang or official Unstable SMP world.
- The creator describes further terrain/build updates as planned; do not assume every location or coordinate is perfectly accurate.
- The page's comments include reports that the external download link has stopped working for some users. Check that the creator's download is available before planning the server around it.
- The page does not clearly state compatibility with Minecraft Java 1.21.11. Test a backup copy in a local Fabric 1.21.11 server first.
- Keep an untouched backup of the downloaded world. Do not commit the large world archive or generated world folder to this Git repository.

## Server integration plan

1. Obtain the world from the creator's Planet Minecraft page.
2. Extract it and identify the actual world folder (the folder containing `level.dat`).
3. Back up the current server world before replacing anything.
4. Test the map in a separate Minecraft Java 1.21.11 Fabric server.
5. Check spawn, important builds, Nether/End data, and server logs.
6. Only after the test succeeds, move the world folder into the server directory and set its folder name as `level-name` in `server.properties`.

Do not upload the world archive to GitHub Actions as a way to host the game. Actions is for repository checks and packaging only, not persistent Minecraft hosting.
