# -------------------------------------------------
# O2 Oxygym Frontend Setup Script (React + Vite + Tailwind)
# -------------------------------------------------

# Ensure running as administrator
If (-NOT ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator"))
{
    Write-Host "Please run this script as Administrator!" -ForegroundColor Red
    Break
}

# Set current directory to frontend folder
$frontendPath = "C:\Users\malun\Desktop\O2Oxygym\frontend"
Set-Location $frontendPath

Write-Host "Cleaning old node_modules and package-lock.json..." -ForegroundColor Cyan

# Close any running dev servers manually before running
Start-Sleep -Seconds 2

# Delete node_modules folder
If (Test-Path ".\node_modules") {
    Remove-Item -Recurse -Force .\node_modules
}

# Delete package-lock.json if exists
If (Test-Path ".\package-lock.json") {
    Remove-Item -Force .\package-lock.json
}

Write-Host "Initializing Vite + React project..." -ForegroundColor Cyan
# Initialize Vite React project
npm create vite@latest . -- --template react

Write-Host "Installing Tailwind CSS and dependencies..." -ForegroundColor Cyan
# Install Tailwind and PostCSS
npm install -D tailwindcss postcss autoprefixer

# Optional: install Tailwind CLI globally
npm install -g tailwindcss

Write-Host "Initializing Tailwind CSS..." -ForegroundColor Cyan
# Initialize Tailwind config
tailwindcss init -p

Write-Host "Creating src folders: components and pages..." -ForegroundColor Cyan
# Create component and pages folders
New-Item -ItemType Directory -Force .\src\components
New-Item -ItemType Directory -Force .\src\p
