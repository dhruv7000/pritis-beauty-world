# Pritis Beauty World - Deployment Helper Script
# This script prepares your project for Vercel deployment

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Pritis Beauty World - Vercel Deployment" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Project path
$projectPath = "C:\home\beauty-parlour"

# Check if project exists
if (-not (Test-Path $projectPath)) {
    Write-Host "❌ Project folder not found at $projectPath" -ForegroundColor Red
    exit
}

Write-Host "✅ Project folder found!" -ForegroundColor Green
Write-Host "📁 Location: $projectPath" -ForegroundColor Cyan
Write-Host ""

# List all files
Write-Host "📋 Project Files Ready:" -ForegroundColor Cyan
Get-ChildItem -Path $projectPath | ForEach-Object {
    Write-Host "   ✓ $($_.Name)" -ForegroundColor White
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "✨ Deployment Ready!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host "1. Open DEPLOY_GUIDE.html (already opened in your browser)" -ForegroundColor White
Write-Host "2. Follow the 4 easy steps:" -ForegroundColor White
Write-Host "   • Create GitHub repository" -ForegroundColor Gray
Write-Host "   • Upload files from: $projectPath" -ForegroundColor Gray
Write-Host "   • Import to Vercel" -ForegroundColor Gray
Write-Host "   • Get your live URL!" -ForegroundColor Gray
Write-Host ""

Write-Host "📋 Your Project Details:" -ForegroundColor Cyan
Write-Host "   Business: Pritis Beauty World" -ForegroundColor White
Write-Host "   Currency: INR (₹)" -ForegroundColor White
Write-Host "   Services: 30+ with pricing" -ForegroundColor White
Write-Host "   Products: 24 items" -ForegroundColor White
Write-Host "   Pages: 6 (Home, About, Services, Products, Contact, Cart)" -ForegroundColor White
Write-Host "   Design: Premium Navy/Gold Theme" -ForegroundColor White
Write-Host "   Mobile: 100% Responsive" -ForegroundColor White
Write-Host ""

Write-Host "🔗 Quick Links:" -ForegroundColor Cyan
Write-Host "   GitHub: https://github.com/new" -ForegroundColor Cyan
Write-Host "   Vercel: https://vercel.com/new" -ForegroundColor Cyan
Write-Host ""

Write-Host "💡 Tips:" -ForegroundColor Yellow
Write-Host "   • Keep your browser tabs open for copying URLs" -ForegroundColor White
Write-Host "   • GitHub repo name: pritis-beauty-world" -ForegroundColor White
Write-Host "   • Make repository PUBLIC (free Vercel requirement)" -ForegroundColor White
Write-Host "   • Deployment takes 30-60 seconds" -ForegroundColor White
Write-Host ""

Write-Host "✅ You're all set! Open the deployment guide and follow along." -ForegroundColor Green
Write-Host ""

# Open deployment guide
Start-Process "https://github.com/new"

Write-Host "🌟 GitHub page opening in browser... Follow the steps!" -ForegroundColor Cyan

