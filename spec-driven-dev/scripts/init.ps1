# Windows PowerShell Init Script for spec-driven-dev skill
# Checks for Node.js/npm and builds local OpenSpec CLI

$ErrorActionPreference = "Stop"

function Write-Log {
    param([string]$Message)
    Write-Host "[SDD-Init] $Message" -ForegroundColor Cyan
}

function Write-ErrorLog {
    param([string]$Message)
    Write-Host "[SDD-Init] ERROR: $Message" -ForegroundColor Red
}

# 1. Check for Node.js and npm
Write-Log "Checking for Node.js environment..."
try {
    $nodeVersion = node --version
    $npmVersion = npm --version
    Write-Log "Node.js found: $nodeVersion"
    Write-Log "npm found: $npmVersion"
} catch {
    Write-ErrorLog "Node.js or npm is NOT installed or not in PATH."
    Write-ErrorLog "Please install Node.js (LTS recommended) to use full OpenSpec capabilities."
    Write-ErrorLog "Falling back to source-reference mode (CLI features will be simulated)."
    exit 1
}

# 2. Locate OpenSpec directory
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$OpenSpecDir = Join-Path $ScriptDir "OpenSpec"

if (-not (Test-Path $OpenSpecDir)) {
    Write-ErrorLog "OpenSpec directory not found at: $OpenSpecDir"
    Write-ErrorLog "Please ensure the skill was cloned correctly."
    exit 1
}

# 3. Check if OpenSpec is already built (dist exists)
$DistDir = Join-Path $OpenSpecDir "dist"
if (Test-Path $DistDir) {
    Write-Log "OpenSpec CLI appears to be already built."
    # Optional: Check if we need to update/rebuild? For now, assume if dist exists, it's good.
    exit 0
}

# 4. Install Dependencies and Build
Write-Log "OpenSpec CLI not built. Starting build process..."
Push-Location $OpenSpecDir

try {
    Write-Log "Installing dependencies (npm install)..."
    npm install
    
    Write-Log "Building OpenSpec (npm run build)..."
    npm run build
    
    Write-Log "OpenSpec CLI built successfully!"
} catch {
    Write-ErrorLog "Failed to build OpenSpec CLI."
    Write-ErrorLog $_
    exit 1
} finally {
    Pop-Location
}

exit 0
