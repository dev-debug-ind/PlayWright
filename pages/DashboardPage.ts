import { Locator, Page } from '@playwright/test';
import { BasePage } from './BasePage';

export class DashboardPage extends BasePage {
  readonly userMenuButton: Locator;
  readonly welcomeMessage: Locator;

  constructor(page: Page) {
    super(page);
    // User menu button showing the username
    this.userMenuButton = this.page.getByRole('button', { name: 'test login' });
    // Welcome message showing "Hi, Test"
    this.welcomeMessage = this.page.getByText('Hi, Test');
  }
}