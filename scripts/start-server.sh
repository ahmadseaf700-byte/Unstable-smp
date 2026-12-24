#!/usr/bin/env bash
set -euo pipefail

SERVER_DIR="${SERVER_DIR:-server}"
JAR="${FABRIC_LAUNCHER_JAR:-fabric-server-launch.jar}"
JAVA_MIN_VERSION="${JAVA_MIN_VERSION:-21}"
MIN_RAM="${MIN_RAM:-2G}"
MAX_RAM="${MAX_RAM:-4G}"

cd "$SERVER_DIR"

if ! command -v java >/dev/null 2>&1; then
  echo "Java is not installed or is not on PATH." >&2
  exit 1
fi

if [[ ! -f "$JAR" ]]; then
  echo "Missing $JAR. Install the Fabric server before starting." >&2
  exit 1
fi

if [[ ! -f eula.txt ]] || ! grep -qx 'eula=true' eula.txt; then
  echo "Minecraft EULA not accepted. Review https://aka.ms/MinecraftEULA, then set eula=true in $SERVER_DIR/eula.txt if you agree." >&2
  exit 1
fi

if [[ ! -f server.properties ]]; then
  echo "Missing server.properties. Copy server.properties.example and configure it first." >&2
  exit 1
fi

exec java -Xms"$MIN_RAM" -Xmx"$MAX_RAM" \
  -XX:+UseG1GC \
  -jar "$JAR" nogui
