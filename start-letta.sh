#!/bin/bash
set -e

# Add uv to PATH
export PATH="$HOME/.local/bin:$PATH"

# Source mainsheet .env for API keys if needed
if [ -f /home/nick/dev/mainsheet/.env ]; then
    set -a
    source /home/nick/dev/mainsheet/.env
    set +a
fi

# Point to containerized Letta database (port 5434 from docker-compose)
export LETTA_PG_URI="postgresql://letta:letta@localhost:5434/letta"

cd /home/nick/dev/letta
echo "Starting Letta server from source..."
echo "Database: $LETTA_PG_URI"
uv run letta server
