#!/bin/bash
# Fix permissions on any mounted codespace directories so abc can read/write them
chown -R abc:abc /codespace 2>/dev/null || true

# Install book-reader skill if not already installed
if ! runuser -l abc -c 'openclaw extensions list 2>/dev/null' | grep -q 'book-reader'; then
    runuser -l abc -c 'openclaw extensions install josharsh-book-reader' || true
fi
