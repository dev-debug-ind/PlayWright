# Push to GitHub Instructions

If Git is not installed on your system, please install it first from: https://git-scm.com/download/win

After installing Git, run the following commands in your terminal:

```bash
cd d:\PlayWright

# Initialize git repository (if not already initialized)
git init

# Configure git with your GitHub credentials
git config user.name "Your Name"
git config user.email "your.email@example.com"

# Add all files
git add .

# Create initial commit
git commit -m "Initial commit: Playwright Login Automation with Email Validation and Dashboard Verification"

# Add remote repository
git remote add origin https://github.com/dev-debug-ind/PlayWright.git

# Push to GitHub
git branch -M main
git push -u origin main
```

## What's Included in This Project

### Files Structure
- **pages/BasePage.ts** - Base page class with common navigation methods
- **pages/LoginPage.ts** - Login page object with locators and actions
- **pages/DashboardPage.ts** - Dashboard page object for user verification
- **tests/login.spec.ts** - Complete test suite with 3 test flows
- **playwright.config.js** - Playwright configuration (sequential execution)
- **README.md** - Project documentation
- **playwright-copilot-rules.txt** - Playwright best practices and standards

### Test Coverage

1. **Email Format Validation**
   - Tests invalid email formats (no @, no domain, double dots, spaces, etc.)
   - Validates correct email format

2. **Invalid Login Flow**
   - Tests login with non-existent credentials
   - Verifies error message display

3. **Valid Login Flow**
   - Tests login with valid credentials
   - Verifies dashboard redirect
   - Confirms correct user ("test login") is logged in
   - Validates welcome message ("Hi, Test")

### Features
- ✅ Email format validation using regex
- ✅ Page Object Model (POM) architecture
- ✅ No hardcoded waits - auto-retrying assertions
- ✅ Robust element waiting for dashboard elements
- ✅ Sequential test execution for stability
- ✅ Comprehensive test coverage

### Running Tests

```bash
# Run all tests
npx playwright test

# Run specific test file
npx playwright test login.spec.ts

# Run with specific browser
npx playwright test --project=chromium

# View HTML report
npx playwright show-report
```

## GitHub Repository
Repository: https://github.com/dev-debug-ind/PlayWright
