# GitHub Push Guide

## Quick Start

Choose one of the following methods to push your code:

### Option 1: Batch Script (Windows Command Prompt)
```bash
# Double-click or run:
push-to-github.bat

# Or in Command Prompt:
cd d:\PlayWright
push-to-github.bat
```

### Option 2: PowerShell Script
```powershell
# In PowerShell:
cd d:\PlayWright
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
.\push-to-github.ps1
```

### Option 3: Manual Commands
```bash
cd d:\PlayWright
git init
git config user.name "dev-debug-ind"
git config user.email "shubhanshusigh@gmail.com"
git add .
git commit -m "Initial commit: Playwright Login Automation"
git remote add origin https://github.com/dev-debug-ind/PlayWright.git
git branch -M main
git push -u origin main
```

## Prerequisites

1. **Git Installation**
   - Download: https://git-scm.com/download/win
   - During installation, select: "Add Git to PATH"
   - Restart terminal/VS Code after installation

2. **GitHub Repository**
   - Repository: https://github.com/dev-debug-ind/PlayWright
   - Make sure the repository exists and you have push access

3. **Authentication**
   - **HTTPS**: Use GitHub username + Personal Access Token
   - **SSH**: Set up SSH key (recommended)

## GitHub Authentication

### Using Personal Access Token (Recommended for HTTPS)

1. Go to: https://github.com/settings/tokens
2. Click "Generate new token (classic)"
3. Select scopes: `repo` (full control of private repositories)
4. Copy the token
5. When git prompts for password, paste the token instead

### Using SSH Key (Recommended)

1. Generate SSH key:
```bash
ssh-keygen -t ed25519 -C "your.email@github.com"
```

2. Add key to GitHub: https://github.com/settings/ssh
3. Change remote URL:
```bash
git remote set-url origin git@github.com:dev-debug-ind/PlayWright.git
git push -u origin main
```

## Troubleshooting

### Git not found
```
Error: Git is not installed or not in PATH
```
**Solution**: Install Git from https://git-scm.com/download/win and restart terminal

### Remote already exists
```
fatal: remote origin already exists
```
**Solution**: Remove existing remote first:
```bash
git remote remove origin
git remote add origin https://github.com/dev-debug-ind/PlayWright.git
git push -u origin main
```

### Authentication failed
```
fatal: Authentication failed
```
**Solution**: 
- Verify GitHub credentials
- Use Personal Access Token instead of password (for HTTPS)
- Or use SSH key authentication

### Branch conflict
```
hint: Updates were rejected because the remote contains work that you do not have locally
```
**Solution**: Pull before pushing:
```bash
git pull origin main
git push origin main
```

## What Gets Pushed

Your repository will contain:

```
PlayWright/
├── pages/
│   ├── BasePage.ts
│   ├── LoginPage.ts
│   └── DashboardPage.ts
├── tests/
│   └── login.spec.ts
├── playwright.config.js
├── package.json
├── README.md
├── .gitignore
└── playwright-copilot-rules.txt
```

## After Push

1. View your repository: https://github.com/dev-debug-ind/PlayWright
2. Add a repository description
3. Set up CI/CD workflows (optional)
4. Invite collaborators if needed

## Verify Push Success

```bash
# Check remote URL
git remote -v

# Check pushed commits
git log --oneline

# View GitHub commits
# Navigate to: https://github.com/dev-debug-ind/PlayWright/commits
```

## Need Help?

For Git issues, refer to: https://git-scm.com/doc
For GitHub help: https://docs.github.com/
