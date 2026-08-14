$ErrorActionPreference = "Stop"

Write-Host "================================================" -ForegroundColor Cyan
Write-Host "Uploading Files to GitHub" -ForegroundColor Cyan
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""

# GitHub configuration
$owner = "dhruv7000"
$repo = "pritis-beauty-world"
$branch = "main"
$repoUrl = "https://github.com/$owner/$repo"

Write-Host "Repository: $repoUrl" -ForegroundColor Cyan
Write-Host ""

# For GitHub REST API, we need a token
Write-Host "To complete this, I need your GitHub Personal Access Token" -ForegroundColor Yellow
Write-Host ""
Write-Host "To get your token:" -ForegroundColor Cyan
Write-Host "1. Go to: https://github.com/settings/tokens" -ForegroundColor White
Write-Host "2. Click 'Generate new token'" -ForegroundColor White
Write-Host "3. Select scope: 'public_repo'" -ForegroundColor White
Write-Host "4. Copy the token" -ForegroundColor White
Write-Host ""

$token = Read-Host "Enter your GitHub Personal Access Token (or press Enter to skip)"

if ([string]::IsNullOrWhiteSpace($token)) {
    Write-Host ""
    Write-Host "Skipping automatic upload." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Alternative: Use GitHub Web Upload" -ForegroundColor Cyan
    Write-Host "1. Go to: https://github.com/dhruv7000/pritis-beauty-world" -ForegroundColor White
    Write-Host "2. Click 'Add file' -> 'Upload files'" -ForegroundColor White
    Write-Host "3. Drag & drop all files from: C:\home\beauty-parlour" -ForegroundColor White
    Write-Host ""
    exit
}

Write-Host ""
Write-Host "Starting upload..." -ForegroundColor Green

# Project path
$projectPath = "C:\home\beauty-parlour"

# Files to upload
$files = @(
    @{path = "index.html"; name = "index.html"},
    @{path = "config.json"; name = "config.json"},
    @{path = "vercel.json"; name = "vercel.json"},
    @{path = ".gitignore"; name = ".gitignore"},
    @{path = "README.md"; name = "README.md"},
    @{path = "QUICKSTART.md"; name = "QUICKSTART.md"},
    @{path = "DEPLOYMENT.md"; name = "DEPLOYMENT.md"}
)

# Get subdirectory files
$stylesCss = "styles/style.css"
$mainJs = "scripts/main.js"

# Add pages
$pageFiles = @("pages/about.html", "pages/services.html", "pages/products.html", "pages/contact.html", "pages/cart.html")

foreach ($file in $pageFiles) {
    $files += @{path = $file; name = $file}
}

$files += @{path = $stylesCss; name = $stylesCss}
$files += @{path = $mainJs; name = $mainJs}

# Base64 encode for API
$pair = "$owner`:$token"
$bytes = [System.Text.Encoding]::ASCII.GetBytes($pair)
$base64 = [System.Convert]::ToBase64String($bytes)
$headers = @{
    "Authorization" = "Basic $base64"
    "Accept" = "application/vnd.github.v3+json"
}

$uploadedCount = 0
$failedCount = 0

foreach ($file in $files) {
    $filePath = Join-Path $projectPath $file.path
    
    if (Test-Path $filePath) {
        Write-Host ""
        Write-Host "📤 Uploading: $($file.name)" -ForegroundColor Cyan
        
        try {
            $content = Get-Content $filePath -Raw
            $fileContent = [System.Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes($content))
            
            $apiUrl = "https://api.github.com/repos/$owner/$repo/contents/$($file.name)"
            
            $body = @{
                message = "Add $($file.name)"
                content = $fileContent
                branch = $branch
            } | ConvertTo-Json
            
            $response = Invoke-RestMethod -Uri $apiUrl -Method Put -Headers $headers -Body $body
            Write-Host "   ✅ Success" -ForegroundColor Green
            $uploadedCount++
        } catch {
            Write-Host "   ❌ Failed: $_" -ForegroundColor Red
            $failedCount++
        }
        
        # Rate limiting - wait between requests
        Start-Sleep -Milliseconds 500
    } else {
        Write-Host "❌ File not found: $filePath" -ForegroundColor Red
        $failedCount++
    }
}

Write-Host ""
Write-Host "================================================" -ForegroundColor Cyan
Write-Host "Upload Complete!" -ForegroundColor Green
Write-Host "================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Uploaded: $uploadedCount files" -ForegroundColor Green
Write-Host "Failed: $failedCount files" -ForegroundColor Yellow
Write-Host ""

Write-Host "✅ Files are now on GitHub!" -ForegroundColor Green
Write-Host ""
Write-Host "NEXT STEP: Deploy to Vercel" -ForegroundColor Green
Write-Host ""
Write-Host "1. Go to: https://vercel.com/new" -ForegroundColor White
Write-Host "2. Click: 'Import Project'" -ForegroundColor White  
Write-Host "3. Paste: https://github.com/dhruv7000/pritis-beauty-world" -ForegroundColor White
Write-Host "4. Click: 'Import'" -ForegroundColor White
Write-Host "5. Click: 'Deploy'" -ForegroundColor White
Write-Host "6. Wait 30-60 seconds ⏳" -ForegroundColor White
Write-Host "7. Get your live URL 🎉" -ForegroundColor White
Write-Host ""
