#!/usr/bin/env bash
set -euo pipefail

REPO="CHEZ0K/minecraft-1.21.1-client"
ASSET="CHEZ0K-1.21.1-PrismInstance.zip"
PRISM_DIR="${HOME}/.local/share/PrismLauncher/instances"
DEST="${PRISM_DIR}/CHEZ0K-1.21.1"
TMP_ZIP="/tmp/${ASSET}"

if [ -d "$PRISM_DIR" ]; then
    echo "Найден Prism Launcher: $PRISM_DIR"
else
    DEST="./CHEZ0K-1.21.1"
    echo "Prism Launcher не найден — распакую в $DEST"
fi

URL="https://github.com/${REPO}/releases/latest/download/${ASSET}"
echo "Скачиваю ${URL} ..."
curl -fL --progress-bar "$URL" -o "$TMP_ZIP"

mkdir -p "$DEST"
echo "Распаковываю в ${DEST} ..."
unzip -qo "$TMP_ZIP" -d "$DEST"
rm -f "$TMP_ZIP"

echo "Готово! Запусти Prism Launcher и открой сборку 'CHEZ0K 1.21.1 (NeoForge 21.1.230)'."
