#!/usr/bin/env bash
# Updates the deployment: pulls the latest code, rebuilds the image and
# recreates the container. Run it from anywhere inside or outside the repo:
#   ./update.sh
set -euo pipefail

# The whole script lives in a function so bash reads it fully before
# `git pull` can replace this file underneath it.
main() {
  cd "$(dirname "${BASH_SOURCE[0]}")"

  git pull --ff-only

  # Build first so a failed build leaves the running container untouched
  sudo docker build -t brainrot-lang .

  sudo docker rm -f brainrot-lang 2>/dev/null || true
  sudo docker run -d --name brainrot-lang --network=nginx-proxy brainrot-lang

  sudo docker image prune -f
}

main "$@"
