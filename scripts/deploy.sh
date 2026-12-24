#!/bin/bash
#
# Make /home/public on the server an exact copy of public/ in this repo.
#
# Files on the server that are not in public/ are DELETED.
#
# Extra arguments are passed to rsync. Preview without changing anything:
#
#   ./scripts/deploy.sh --dry-run
#
set -euo pipefail

#
# This file isn't checked into source control. It contains lines like:
#
# DEPLOY_HOST=the-server-where-jedcn.com-is-hosted
# DEPLOY_USER=the-user-that-can-rsync-into-DEPLOY_HOST
source ~/.jedcn.com.rc
: "${DEPLOY_HOST:?DEPLOY_HOST must be set in ~/.jedcn.com.rc}"
: "${DEPLOY_USER:?DEPLOY_USER must be set in ~/.jedcn.com.rc}"

# public/ in this repo, wherever the script is run from. The trailing slash
# means "the contents of public/", not the folder itself.
LOCAL_DIR="$(cd "$(dirname "$0")/.." && pwd)/public/"
DEPLOY_HOST_DIR=/home/public/

echo "Syncing $LOCAL_DIR to $DEPLOY_HOST:$DEPLOY_HOST_DIR"

rsync --verbose --archive --compress --delete --exclude=.DS_Store "$@" \
  "$LOCAL_DIR" "$DEPLOY_USER@$DEPLOY_HOST:$DEPLOY_HOST_DIR"
