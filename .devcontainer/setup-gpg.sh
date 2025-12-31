#!/bin/bash

if [ -n "$GPG_PRIVATE_KEY" ]; then
    # Import the private GPG key
    echo "$GPG_PRIVATE_KEY" | gpg --batch --import
    
    # Configure GPG agent with passphrase if provided
    if [ -n "$GPG_PASSPHRASE" ]; then
        mkdir -p ~/.gnupg
        chmod 700 ~/.gnupg
        
        # Configure GPG agent to cache the passphrase
        cat > ~/.gnupg/gpg-agent.conf <<EOF
default-cache-ttl 34560000
max-cache-ttl 34560000
EOF
        chmod 600 ~/.gnupg/gpg-agent.conf
        
        # Reload GPG agent
        gpgconf --kill gpg-agent
        gpg-agent --daemon
        
        # Pre-cache the passphrase
        echo "test" | gpg --batch --passphrase "$GPG_PASSPHRASE" --pinentry-mode loopback -u A006EAFA63033CCB6505C9B634BDC54874CDE876 --sign --armor > /dev/null 2>&1
    fi
    
    echo "✓ GPG private key imported successfully"
fi
