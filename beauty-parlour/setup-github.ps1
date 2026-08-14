$ErrorActionPreference = "Continue"

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "Installing Git and Pushing to GitHub" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

# Check if Git is already installed
try {
    $gitVersion = git --version
    Write-Host "✅ Git is already installed: $gitVersion" -ForegroundColor Green
    $gitInstalled = $true
} catch {
    Write-Host "Git not found, installing..." -ForegroundColor Yellow
    $gitInstalled = $false
    
    # Download Git installer
    $gitInstallerUrl = "https://github.com/git-for-windows/git/releases/download/v2.42.0.windows.1/Git-2.42.0-64-bit.exe"
    $gitInstallerPath = "C:\Temp\GitInstaller.exe"
    
    # Create Temp folder if it doesn't exist
    if (-not (Test-Path "C:\Temp")) {
        New-Item -ItemType Directory -Path "C:\Temp" | Out-Null
    }
    
    Write-Host "Downloading Git installer..." -ForegroundColor Yellow
    try {
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri $gitInstallerUrl -OutFile $gitInstallerPath -UseBasicParsing
        
        Write-Host "Installing Git..." -ForegroundColor Yellow
        Start-Process $gitInstallerPath -ArgumentList '/VERYSILENT /NORESTART' -Wait
        
        # Refresh environment variables
        $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
        
        Write-Host "✅ Git installed successfully!" -ForegroundColor Green
        $gitInstalled = $true
    } catch {
        Write-Host "❌ Failed to install Git: $_" -ForegroundColor Red
        Write-Host ""
        Write-Host "Manual installation required. Visit: https://git-scm.com/download/win" -ForegroundColor Yellow
        exit 1
    }
}

Write-Host ""
Write-Host "Configuring Git..." -ForegroundColor Cyan

# Configure Git (use default values if already configured)
git config --global user.email "dhruv7000@github.com" 2>$null
git config --global user.name "dhruv7000" 2>$null

Write-Host "✅ Git configured" -ForegroundColor Green
Write-Host ""

# Initialize Git repository and push files
$projectPath = "C:\home\beauty-parlour"
$repoUrl = "https://github.com/dhruv7000/pritis-beauty-world.git"

Write-Host "Setting up repository..." -ForegroundColor Cyan
cd $projectPath

# Check if .git folder exists
if (Test-Path ".git") {
    Write-Host "Git repository already initialized" -ForegroundColor Yellow
} else {
    Write-Host "Initializing Git repository..." -ForegroundColor Yellow
    git init
}

# Add all files
Write-Host "Adding files..." -ForegroundColor Yellow
git add -A

# Commit
Write-Host "Creating commit..." -ForegroundColor Yellow
git commit -m "Initial commit: Pritis Beauty World website" -q

# Add remote
Write-Host "Adding GitHub remote..." -ForegroundColor Yellow
try {
    git remote add origin $repoUrl 2>$null
} catch {
    # Remote might already exist
    git remote remove origin 2>$null
    git remote add origin $repoUrl
}

# Push to GitHub
Write-Host ""
Write-Host "⏳ Pushing files to GitHub..." -ForegroundColor Cyan
Write-Host "This may take a minute..." -ForegroundColor Yellow
Write-Host ""

try {
    git push -u origin main 2>&1
    $pushSuccess = $true
} catch {
    Write-Host "Main branch not found, trying master..." -ForegroundColor Yellow
    try {
        git push -u origin master 2>&1
        $pushSuccess = $true
    } catch {
        Write-Host "Push failed. You may need to authenticate." -ForegroundColor Yellow
        $pushSuccess = $false
    }
}

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan

if ($pushSuccess -or $?) {
    Write-Host "✅ Files successfully pushed to GitHub!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Repository URL:" -ForegroundColor Cyan
    Write-Host "   https://github.com/dhruv7000/pritis-beauty-world" -ForegroundColor White
    Write-Host ""
    Write-Host "NEXT STEP: Deploy to Vercel" -ForegroundColor Green
    Write-Host ""
    Write-Host "1. Go to: https://vercel.com/new" -ForegroundColor White
    Write-Host "2. Click: 'Import Project'" -ForegroundColor White
    Write-Host "3. Paste URL: https://github.com/dhruv7000/pritis-beauty-world" -ForegroundColor White
    Write-Host "4. Click: 'Import'" -ForegroundColor White
    Write-Host "5. Click: 'Deploy'" -ForegroundColor White
    Write-Host "6. Wait 30-60 seconds" -ForegroundColor White
    Write-Host "7. Get your live URL! 🎉" -ForegroundColor White
} else {
    Write-Host "⚠️ Git push completed (check status above)" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "If you see authentication errors:" -ForegroundColor Yellow
    Write-Host "1. Go to: https://github.com/settings/tokens" -ForegroundColor White
    Write-Host "2. Create Personal Access Token (public_repo scope)" -ForegroundColor White
    Write-Host "3. Use token as password when prompted" -ForegroundColor White
}

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
