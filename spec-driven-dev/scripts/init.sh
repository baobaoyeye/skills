#!/bin/bash
# macOS/Linux Init Script for spec-driven-dev skill
# Checks for Node.js/npm and builds local OpenSpec CLI

set -e

log() {
    echo -e "\033[36m[SDD-Init] $1\033[0m"
}

error() {
    echo -e "\033[31m[SDD-Init] ERROR: $1\033[0m"
}

# 1. Check for Node.js and npm
log "Checking for Node.js environment..."
if ! command -v node &> /dev/null || ! command -v npm &> /dev/null; then
    error "Node.js or npm is NOT installed or not in PATH."
    error "Please install Node.js (LTS recommended) to use full OpenSpec capabilities."
    error "Falling back to source-reference mode (CLI features will be simulated)."
    exit 1
fi

NODE_VERSION=$(node --version)
NPM_VERSION=$(npm --version)
log "Node.js found: $NODE_VERSION"
log "npm found: $NPM_VERSION"

# 2. Locate OpenSpec directory
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
OPENSPEC_DIR="$SCRIPT_DIR/OpenSpec"

if [ ! -d "$OPENSPEC_DIR" ]; then
    error "OpenSpec directory not found at: $OPENSPEC_DIR"
    error "Please ensure the skill was cloned correctly."
    exit 1
fi

# 3. Check if OpenSpec is already built (dist exists)
if [ -d "$OPENSPEC_DIR/dist" ]; then
    log "OpenSpec CLI appears to be already built."
    # Optional: Check if we need to update/rebuild? For now, assume if dist exists, it's good.
    exit 0
fi

# 4. Install Dependencies and Build
log "OpenSpec CLI not built. Starting build process..."
cd "$OPENSPEC_DIR"

log "Installing dependencies (npm install)..."
npm install

log "Building OpenSpec (npm run build)..."
npm run build

log "OpenSpec CLI built successfully!"
exit 0
