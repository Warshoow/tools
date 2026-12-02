#!/usr/bin/env bash
# earshot en Docker : les fichiers sont écrits dans le dossier courant.
# grab exec earshot make "three variations of a footstep on gravel" -o step.ogg
# grab exec earshot --rebuild   (reconstruit l'image, ex. pour une nouvelle version d'earshot)
set -euo pipefail
HERE="$(cd "$(dirname "$0")" && pwd)"
IMAGE=grab-earshot
if [[ "${1:-}" == "--rebuild" ]]; then
  docker build --pull -t "$IMAGE" --build-arg EARSHOT_REF="${EARSHOT_REF:-main}" "$HERE"; exit
fi
docker image inspect "$IMAGE" >/dev/null 2>&1 || docker build -t "$IMAGE" "$HERE"
docker volume inspect grab-earshot-cache >/dev/null 2>&1 || {
  docker volume create grab-earshot-cache >/dev/null
  docker run --rm -v grab-earshot-cache:/cache --entrypoint chown "$IMAGE" "$(id -u):$(id -g)" /cache
}
tty=(); [[ -t 0 && -t 1 ]] && tty=(-it)
exec docker run --rm "${tty[@]}" -u "$(id -u):$(id -g)" \
  -v "$PWD":/work -v grab-earshot-cache:/cache "$IMAGE" "$@"
