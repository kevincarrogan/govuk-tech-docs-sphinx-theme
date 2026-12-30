import { defineConfig, devices } from "@playwright/test";

// Run this with `just test-screenshots`, which uses Playwright's Docker image. Pictures
// taken anywhere else won't match the saved ones.
export default defineConfig({
  testDir: "tests/screenshots",
  snapshotPathTemplate: "{testDir}/__screenshots__/{arg}-{projectName}{ext}",
  forbidOnly: !!process.env.CI,
  reporter: [["list"], ["html", { open: "never" }]],
  use: { baseURL: "http://docs.test" },
  projects: [
    { name: "desktop", use: { ...devices["Desktop Chrome"] } },
    { name: "phone", use: { ...devices["Pixel 7"] } },
  ],
});
