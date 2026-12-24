# List available recipes
default:
    @just --list

# Serve the site locally at http://localhost:8000
preview:
    python3 -m http.server 8000 --directory public

# Make the server match public/ exactly (deletes anything else there). Try: just deploy --dry-run
deploy *args:
    ./scripts/deploy.sh {{args}}
