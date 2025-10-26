# https://just.systems
_default:
    @just --list --unsorted

# Build needed container images
_build:
    docker compose build

# Build and start the stack
start: _build
    docker compose up

# Stop the stack
stop:
    docker compose --profile debug down

# Launch a spare sh container
spare:
    docker compose --profile debug run --rm spare

# Scan for viruses all downloaded files
clam-scan-all:
    docker compose exec clamav \
        clamscan \
            --bell \
            --recursive=yes \
            --verbose \
            /downloads

get-qbit-pwd:
    @docker compose logs qbittorrent \
        | grep -E 'A temporary password is provided [^:]+: ([^\s]+)'
