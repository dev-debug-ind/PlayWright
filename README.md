# Playwright Login Automation

This project demonstrates automated UI testing for the CareerFlow login page using Playwright and Page Object Model (POM).

## Project Structure

- `pages/BasePage.ts` - Base page class with common navigation methods
- `pages/LoginPage.ts` - Login page object with locators and actions
- `pages/DashboardPage.ts` - Dashboard page object with user verification locators
- `tests/login.spec.ts` - Test suite for login flows
- `playwright.config.js` - Playwright configuration

## Test Flows

The test suite includes three end-to-end flows, each with 3 steps:

### Email Format Validation:
1. Navigate to the login page and verify elements are visible
2. Test various invalid email formats (no @, no domain, double dots, etc.) and verify they fail regex validation
3. Test valid email format and verify it passes validation

### Invalid Login Flow:
1. Navigate to the login page and verify elements are visible
2. Fill invalid credentials and submit the login form
3. Assert that an error message is displayed

### Valid Login Flow:
1. Navigate to the login page and verify elements are visible
2. Fill valid credentials and submit the login form
3. Assert successful login by verifying:
   - Redirect to dashboard page (`https://app.careerflow.ai/dashboard`)
   - Correct user "test login" is displayed in the user menu
   - Welcome message "Hi, Test" is shown on dashboard

## Features

- ✅ **Email Format Validation**: Regex-based validation for proper email formats
- ✅ **Page Object Model**: Clean, reusable classes for Login and Dashboard pages
- ✅ **No hardcoded waits**: Auto-retrying assertions only
- ✅ **Meaningful assertions**: Verifies URL, title, username, welcome message, and email formats
- ✅ **User verification**: Confirms correct user authentication and dashboard access
- ✅ **Modular code**: Actions encapsulated in methods for easy maintenance

## Configuration

- **Sequential Test Execution**: Tests run one after another to avoid state interference
- **Robust Element Waiting**: Explicit waits for dashboard elements to ensure stability
- **Auto-retrying Assertions**: No hardcoded waits, using Playwright's built-in retry mechanisms

## Running the Tests

```bash
# Install dependencies
npm install

# Run all tests
npx playwright test

# Run specific test
npx playwright test login.spec.ts

# Run with specific browser
npx playwright test --project=chromium

# View test report
npx playwright show-report
```

## Requirements Met

- ✅ End-to-end flow with at least 3 steps
- ✅ Meaningful assertions at each step
- ✅ No hardcoded waits (uses auto-retrying assertions)
- ✅ Code is readable, modular, and reusable
- ✅ Page Object Model structure