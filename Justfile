# Sci-Fi Book Showcase

# Default target: build the site
default: build

# Build the site (embeds summaries into books.json)
build:
    node build.js

# Start webserver and open in Firefox
open:
    -pkill -f "serve.js" 2>/dev/null
    sleep 1
    node serve.js 9090 &
    sleep 1
    firefox http://localhost:9090

# Stop the webserver
stop:
    -pkill -f "serve.js" 2>/dev/null

# Deploy dist directory to pi0 (pi1 syncs hourly from pi0 via
# /usr/local/bin/sync-from-pi0.sh). The bozohttpd docroot is root:wheel, so
# stage to /tmp as paul and rsync into place with doas. Port 22 is required:
# ~/.ssh/config forces port 2 for *.buetow.org (the OpenBSD frontends).
dist:
    rsync -a --delete -e "ssh -p 22" dist/ paul@pi0.lan.buetow.org:/tmp/scifi-dist/
    ssh -p 22 paul@pi0.lan.buetow.org "doas rsync -a --delete /tmp/scifi-dist/ /var/www/html/scifi/ && doas /usr/sbin/chown -R root:wheel /var/www/html/scifi && rm -rf /tmp/scifi-dist"
