#!/usr/bin/env bash
set -euo pipefail

REPO_OWNER="rogerpousada"
REPO_NAME="conftmux"
BRANCH="${CONFTMUX_BRANCH:-main}"
RAW_URL="https://raw.githubusercontent.com/${REPO_OWNER}/${REPO_NAME}/${BRANCH}/.tmux.conf"
TARGET_FILE="${HOME}/.tmux.conf"

if ! command -v curl >/dev/null 2>&1; then
  echo "Erro: 'curl' não está instalado. Instale o curl e tente novamente." >&2
  exit 1
fi

TMP_FILE="$(mktemp)"
cleanup() {
  rm -f "$TMP_FILE"
}
trap cleanup EXIT

echo "Baixando .tmux.conf de ${RAW_URL}..."
curl -fsSL "$RAW_URL" -o "$TMP_FILE"

if [ ! -s "$TMP_FILE" ]; then
  echo "Erro: o arquivo baixado está vazio. Nenhuma alteração foi feita." >&2
  exit 1
fi

if [ -e "$TARGET_FILE" ] || [ -L "$TARGET_FILE" ]; then
  BACKUP_FILE="${TARGET_FILE}.bak.$(date +%Y%m%d_%H%M%S)"
  cp -L "$TARGET_FILE" "$BACKUP_FILE" 2>/dev/null || cp -a "$TARGET_FILE" "$BACKUP_FILE"
  echo "Backup do arquivo anterior salvo em: ${BACKUP_FILE}"
fi

install -m 644 "$TMP_FILE" "$TARGET_FILE"
echo "Configuração instalada com sucesso em: ${TARGET_FILE}"

if ! command -v tmux >/dev/null 2>&1; then
  echo "Aviso: 'tmux' não foi encontrado no PATH. Instale o tmux para utilizar a configuração."
  exit 0
fi

if tmux list-sessions >/dev/null 2>&1; then
  tmux source-file "$TARGET_FILE"
  echo "Sessão ativa do tmux detectada e configuração recarregada."
else
  echo "Para usar, inicie o tmux com: tmux"
fi
