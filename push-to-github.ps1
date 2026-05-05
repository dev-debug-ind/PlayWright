# This script pushes the Playwright automation code to GitHub
# Make sure Git is installed first: https://git-scm.com/download/win

Set-Location "d:\PlayWright"

# Check if git is available
$gitPath = (Get-Command git -ErrorAction SilentlyContinue).Source
if (-not $gitPath) {
    Write-Host "Git is not installed or not in PATH." -ForegroundColor Red
    Write-Host "Please install Git from: https://git-scm.com/download/win" -ForegroundColor Yellow
    Write-Host "Make sure to select 'Add Git to PATH' during installation." -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Playwright Automation - Push to GitHub" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Initialize git repository
Write-Host "[Step 1/6] Initializing git repository..." -ForegroundColor Green
git init

# Configure git
Write-Host ""
Write-Host "[Step 2/6] Configuring git..." -ForegroundColor Green
git config user.name "Developer"
git config user.email "dev@example.com"

# Add all files
Write-Host ""
Write-Host "[Step 3/6] Adding files..." -ForegroundColor Green
git add .

# Create commit
Write-Host ""
Write-Host "[Step 4/6] Creating commit..." -ForegroundColor Green
git commit -m "Initial commit: Playwright Login Automation with Email Validation and Dashboard Verification

- Email format validation (regex-based)
- Page Object Model architecture
- Three comprehensive test flows
- No hardcoded waits (auto-retrying assertions)
- Sequential test execution for stability
- Dashboard user verification"

# Add remote
Write-Host ""
Write-Host "[Step 5/6] Adding GitHub remote..." -ForegroundColor Green
git remote add origin https://github.com/dev-debug-ind/PlayWright.git

# Set branch to main and push
Write-Host ""
Write-Host "[Step 6/6] Pushing to GitHub..." -ForegroundColor Green
git branch -M main
git push -u origin main

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Push Complete!" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Repository: https://github.com/dev-debug-ind/PlayWright" -ForegroundColor Yellow
Write-Host ""
Read-Host "Press Enter to exit"
