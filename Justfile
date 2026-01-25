# Sci-Fi Book Showcase

# Default target: build the site
default: build

# Build the site (embeds summaries into books.json)
build:
    node build.js

# Start webserver and open in Firefox
open:
    python -m http.server 9000 &
    sleep 1
    firefox http://localhost:9000

# Stop the webserver
stop:
    pkill -f "http.server 9000" || true
