@echo off
REM This script pushes the Playwright automation code to GitHub
REM Make sure Git is installed first: https://git-scm.com/download/win

cd /d d:\PlayWright

REM Check if git is available
where git >nul 2>nul
if errorlevel 1 (
    echo Git is not installed or not in PATH.
    echo Please install Git from: https://git-scm.com/download/win
    echo Make sure to select "Add Git to PATH" during installation.
    pause
    exit /b 1
)

echo.
echo ========================================
echo Playwright Automation - Push to GitHub
echo ========================================
echo.

REM Initialize git repository
echo [Step 1/6] Initializing git repository...
git init

REM Configure git (optional - set your credentials)
echo.
echo [Step 2/6] Configuring git...
echo Note: Update user.name and user.email in the commands if needed
git config user.name "Developer"
git config user.email "dev@example.com"

REM Add all files
echo.
echo [Step 3/6] Adding files...
git add .

REM Create commit
echo.
echo [Step 4/6] Creating commit...
git commit -m "Initial commit: Playwright Login Automation with Email Validation and Dashboard Verification

- Email format validation (regex-based)
- Page Object Model architecture
- Three comprehensive test flows
- No hardcoded waits (auto-retrying assertions)
- Sequential test execution for stability
- Dashboard user verification"

REM Add remote
echo.
echo [Step 5/6] Adding GitHub remote...
git remote add origin https://github.com/dev-debug-ind/PlayWright.git

REM Set branch to main and push
echo.
echo [Step 6/6] Pushing to GitHub...
git branch -M main
git push -u origin main

echo.
echo ========================================
echo Push Complete!
echo ========================================
echo.
echo Repository: https://github.com/dev-debug-ind/PlayWright
echo.
pause
