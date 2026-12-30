import { fileURLToPath } from "node:url";

import { expect, test } from "@playwright/test";

// Serve the built site at the base URL. Opening the files directly would hide the crest in
// the footer, because browsers block mask images on pages opened from disk.
test.beforeEach(async ({ page, baseURL }) => {
  await page.route(`${baseURL}/**`, (route) => {
    const { pathname } = new URL(route.request().url());
    const file = new URL(`_build${pathname}`, import.meta.url);

    return route.fulfill({ path: fileURLToPath(file) });
  });
});

test("a page has the GOV.UK header, footer and text styles", async ({ page }) => {
  await page.goto("/index.html");

  await expect(page).toHaveScreenshot("page.png", { fullPage: true });
});
