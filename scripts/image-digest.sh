#!/usr/bin/env bash
# Digest образа по тегу из реестра: scripts/image-digest.sh ghcr.io/bonavi/obsi-mcp:latest → sha256:…
# Для image.digest чарта app: в values.yaml.gotmpl
#   digest: {{ exec "../common/scripts/image-digest.sh" (list "ghcr.io/…/app:latest") }}
# Это digest индекса (multi-platform) — тот же, что видит kubelet, так что под тянет ровно его.
# Нужен docker с buildx; приватный реестр — после docker login. Нет образа или доступа — ошибка,
# и helmfile не задеплоит ничего, а не молча откатит тег
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Использование: $0 <образ:тег>" >&2
  exit 2
fi

digest="$(docker buildx imagetools inspect "$1" --format '{{.Manifest.Digest}}')"
case "$digest" in
  sha256:*) printf '%s' "$digest" ;;
  *) echo "Не удалось получить digest $1: $digest" >&2; exit 1 ;;
esac
