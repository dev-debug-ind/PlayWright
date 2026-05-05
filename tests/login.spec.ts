import { test, expect } from '@playwright/test';
import { LoginPage } from '../pages/LoginPage';
import { DashboardPage } from '../pages/DashboardPage';

// Email validation helper function
function isValidEmail(email: string): boolean {
  // Email regex that requires @ and at least one dot in domain
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  return emailRegex.test(email) && !email.includes('..') && !email.startsWith('.') && !email.endsWith('.') && email.split('@')[1].includes('.');
}

test.describe('Login Flow', () => {
  test('should validate email format before submission', async ({ page }) => {
    const loginPage = new LoginPage(page);

    // Step 1: Navigate to login page
    await loginPage.navigate('https://app.careerflow.ai/login');
    await page.waitForURL('https://app.careerflow.ai/login');

    // Test invalid email formats
    const invalidEmails = [
      'invalidemail',           // No @ symbol
      'invalid@',              // No domain
      '@domain.com',           // No local part
      'invalid@domain',        // No TLD
      'invalid..email@domain.com', // Double dots
      'invalid email@domain.com',  // Space in local part
      'invalid@domain..com'    // Double dots in domain
    ];

    for (const invalidEmail of invalidEmails) {
      // Verify email is invalid according to regex
      expect(isValidEmail(invalidEmail)).toBe(false);

      // Step 2: Fill invalid email format
      await loginPage.fillEmail(invalidEmail);
      await loginPage.fillPassword('testpassword');

      // Step 3: Attempt to submit - should remain on login page or show error
      await loginPage.clickLogin();

      // Verify we stay on login page (form doesn't accept invalid email)
      await expect(page).toHaveURL('https://app.careerflow.ai/login');
    }

    // Test valid email format
    const validEmail = 'test@example.com';
    expect(isValidEmail(validEmail)).toBe(true);

    // Fill valid email and attempt submission
    await loginPage.fillEmail(validEmail);
    await loginPage.fillPassword('testpassword');
    await loginPage.clickLogin();

    // Valid email should be accepted by form (may show auth error but not format error)
    // We just verify we can attempt submission with valid format
    await page.waitForTimeout(1000); // Brief wait for any response
  });

  test('should handle valid login and verify dashboard access', async ({ page }) => {
    const loginPage = new LoginPage(page);
    const dashboardPage = new DashboardPage(page);

    // Step 1: Navigate to login page
    await loginPage.navigate('https://app.careerflow.ai/login');
    await page.waitForURL('https://app.careerflow.ai/login');

    // Assert page loaded correctly
    await expect(loginPage.emailInput).toBeVisible();
    await expect(loginPage.passwordInput).toBeVisible();

    // Step 2: Fill valid credentials and submit
    await loginPage.fillEmail('shubhanshusigh@gmail.com');
    await loginPage.fillPassword('Testing@4321');
    await loginPage.clickLogin();

    // Step 3: Assert successful login - verify we're redirected to dashboard and user is logged in
    await page.waitForURL('https://app.careerflow.ai/dashboard', { timeout: 10000 });
    await expect(page).toHaveURL('https://app.careerflow.ai/dashboard');
    await expect(page).toHaveTitle('Welcome to Dashboard');
    
    // Wait for dashboard elements to be visible
    await dashboardPage.userMenuButton.waitFor({ state: 'visible', timeout: 5000 });
    await dashboardPage.welcomeMessage.waitFor({ state: 'visible', timeout: 5000 });
    
    await expect(dashboardPage.userMenuButton).toBeVisible();
    await expect(dashboardPage.welcomeMessage).toBeVisible();
  });
});