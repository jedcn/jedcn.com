# List available recipes
default:
    @just --list

# Serve the site locally at http://localhost:8000
preview:
    python3 -m http.server 8000

# Sync the site to the server with rsync (needs ~/.jedcn.com.rc)
deploy:
    ./scripts/deploy.sh
