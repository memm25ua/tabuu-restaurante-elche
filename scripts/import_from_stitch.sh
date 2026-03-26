#!/usr/bin/env bash
set -euo pipefail
if [[ $# -lt 2 ]]; then
  echo "Usage: $0 <stitch-url-or-project-id> <slug>" >&2
  exit 1
fi
SOURCE="$1"
SLUG="$2"
case "$SOURCE" in
  http*) PROJECT_ID="$(printf '%s' "$SOURCE" | /usr/bin/sed -E 's#.*projects/([0-9]+).*#\1#')" ;;
  *) PROJECT_ID="$SOURCE" ;;
esac
echo "Resolved project: $PROJECT_ID"
echo "Create the site directory for $SLUG and pull the page with stitch-sdk."
