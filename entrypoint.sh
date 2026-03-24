#!/bin/bash
set -e

if [ -f /home/claude/project/.MOUNT_REQUIRED ]; then
    echo "Error: missing bind mount for /home/claude/project"
    echo
    echo "Start the container like this:"
    echo "  podman run -it --rm \\"
    echo "    -v /path/to/project/on/host:/home/claude/project:Z \\"
    echo "    dev-claude-ai:latest"
    exit 1
fi

cd /home/claude/project

echo "Mounted project is ready in /home/claude/project"
echo "Useful commands:"
echo "  git status"
echo "  claude help"
echo

exec "$@"