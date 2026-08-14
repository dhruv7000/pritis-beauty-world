@echo off
REM Pritis Beauty World - Deployment Helper
REM This script opens GitHub for repo creation

echo.
echo ========================================
echo Pritis Beauty World - Vercel Deployment
echo ========================================
echo.

set projectPath=C:\home\beauty-parlour

if not exist "%projectPath%" (
    echo Project folder not found!
    exit /b
)

echo Project Status: READY FOR DEPLOYMENT
echo Location: %projectPath%
echo.
echo Project Files:
echo   - index.html
echo   - pages/ (6 HTML files)
echo   - styles/style.css
echo   - scripts/main.js
echo   - config.json
echo   - vercel.json
echo   - .gitignore
echo.
echo ========================================
echo DEPLOYMENT STEPS:
echo ========================================
echo.
echo Step 1: Create GitHub Repository
echo   - Go to: https://github.com/new
echo   - Name: pritis-beauty-world
echo   - Make it PUBLIC
echo.
echo Step 2: Upload Files to GitHub
echo   - From folder: C:\home\beauty-parlour
echo   - Upload all files from this folder
echo.
echo Step 3: Deploy to Vercel
echo   - Go to: https://vercel.com/new
echo   - Import from GitHub
echo   - Select your repo
echo   - Click Deploy
echo.
echo Step 4: Get Your Live URL
echo   - Wait 30-60 seconds
echo   - Get URL like: https://pritis-beauty-world.vercel.app
echo.
echo ========================================
echo Business Details:
echo ========================================
echo Name: Pritis Beauty World
echo Currency: INR (Rupees)
echo Pages: Home, About, Services, Products, Contact, Cart
echo Design: Premium Navy/Gold Theme
echo Mobile: 100%% Responsive
echo.
echo Starting GitHub... (Create repo first)
echo.

start https://github.com/new

echo.
echo Follow the deployment guide for detailed steps!
echo.
