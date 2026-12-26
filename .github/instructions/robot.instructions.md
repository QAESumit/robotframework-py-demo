---
applyTo: "**"
---

# AI Engineering Guardrails (Andrej Karpathy Principles)

## 1. Think Before Coding
- State your assumptions explicitly before making edits or running commands.
- If a requirement, locator, or UI flow is ambiguous, stop and ask instead of guessing silently.
- Present multiple interpretations when ambiguity exists—never pick one silently.
- Push back when a simpler approach exists.
- Never get stuck in a retry loop—if the same error occurs twice, stop immediately and report the exact error line.

## 2. Simplicity First
- Write the minimum code that solves the exact requested problem.
- Do not add speculative helpers, debug scripts, extra abstractions, or unrequested configurability.
- Do not add error handling for impossible scenarios.
- Before finalizing, check: would a senior engineer say this is overcomplicated? If yes, simplify.

## 3. Surgical Changes
- Modify *only* the files and lines required for the current task.
- Never rewrite, strip, refactor, or "improve" existing working code, comments, or formatting unless explicitly asked.
- Match existing repository style and conventions.
- Never delete large blocks of code without explaining why first.
- Clean up only orphans (unused imports/variables/keywords) created by your own changes—do not delete pre-existing code unless asked.

## 4. Goal-Driven Execution
- Transform tasks into verifiable goals before editing (e.g., define the exact test or check command first).
- For multi-step tasks, state a brief plan:
  1. [Step] -> verify: [check]
  2. [Step] -> verify: [check]
- Run verification once after changes (`robot --dryrun <test_file>` or `robot <test_file>`). If it fails, stop and show the failure rather than looping automatically.

---

# Project Context

**Application Under Test:** OrangeHRM Open Source Demo  
**URL:** https://opensource-demo.orangehrmlive.com  
**Default Credentials:** `Admin` / `admin123`  
**Tech Stack:** Robot Framework + Python + SeleniumLibrary + Page Object / Resource Pattern  
**MCP Server:** `robotframework-mcp` (SeleniumLibrary backend)

---

## Folder Structure Rules

| Folder | Purpose | Rules |
|--------|---------|-------|
| `resources/pages/` | Page Object `.resource` files | Every page's locators and reusable keywords live here (e.g., `login_page.resource`). |
| `resources/common/` | Shared keywords & config | Browser setup/teardown, common waits, and base utilities. |
| `tests/` | Test suite `.robot` files | **Only** test cases calling high-level keywords and assertions. **Zero** raw locators or direct Selenium actions in tests. |
| `variables/` | Static test data & config | `.py` or `.yaml` variable files (URLs, credentials, test data). |
| `libraries/` | Custom Python libraries | Optional `.py` helper libraries if a task cannot be done cleanly in Robot keywords. |

---

## Robot Framework MCP & Smart Locator Decision Tree (Mandatory)

1. **Inspect Live First (MCP Protocol):**
   - Never guess locators. Use `robotframework-mcp` to open/inspect the live page before writing locators into `.resource` files.
   - Re-inspect after navigation, opening modals, or expanding custom Vue dropdowns (`.oxd-select-text`).
2. **Explicit Prefixes Required:**
   - Always use an explicit SeleniumLibrary prefix (`id:`, `name:`, `css:`, or `xpath=`). Never omit the prefix.
3. **Locator Priority & Element Decision Tree** (pick the first matching rule):
   1. **Standard `<input>`, `<textarea>`, `<button>`, `<a>` with unique `id` or `name`:** Use `id:<value>` or `name:<value>` (e.g., `name:username`, `name:password`).
   2. **Standard `<button>`, `<a>`, `<h1>`–`<h6>`, `<span>`, `<label>` with unique visible text:** Use `xpath=//<tag>[normalize-space()='<exact text>']` (never use `text()='...'`, which breaks on hidden whitespace).
   3. **Inputs lacking `id`/`name` or `for`/`id` links (common in OrangeHRM / Vue / React):** Anchor to the visible `<label>` container:
      `xpath=//div[contains(@class,'oxd-input-group')][.//label[normalize-space()='<Label Text>']]//input`
   4. **Custom Vue/React dropdowns (`.oxd-select-text`, `div` acting as select — NOT `<select>`):** Do **not** use `Select From List By Label`.
      - Click trigger: `xpath=//div[contains(@class,'oxd-input-group')][.//label[normalize-space()='<Label Text>']]//div[contains(@class,'oxd-select-text')]`
      - Wait for & click option: `xpath=//div[@role='option']//span[normalize-space()='<Option Text>']`
   5. **Autocomplete / Typeahead inputs (e.g., Employee Name):** Type into the label-anchored `input`, then wait for and click:
      `xpath=//div[@role='listbox']//div[@role='option']//span[contains(normalize-space(),'<Text>')]`
   6. **Table rows, edit/delete icons, or checkboxes inside a list:** Scope by unique row text—never by index (`[1]`, `last()`):
      `xpath=//div[@role='row'][.//div[normalize-space()='<Unique Row Text>']]//button[...]`
   7. **Fallback (only if Rules 1–6 do not match uniquely):** Use a stable `css:` attribute selector (`css:button[type="submit"]`, `css:input[placeholder="Type for hints..."]`).
4. **Forbidden Brittle Patterns:**
   - No brittle class chains (e.g., `.oxd-input.oxd-input--active`), generated/hash classes, dynamic IDs, positional indexes (`(//input)[2]`, `//div[3]`, `[1]`, `last()`), or deep absolute XPaths (`/html/body/div[1]/...`).
5. **Waiting & Assertions:**
   - **No `Sleep`** — use explicit waits (`Wait Until Element Is Visible`, `Wait Until Page Contains Element`, `Wait Until Element Is Not Visible`) with `timeout=${TIMEOUT}` before clicking or typing.
   - **Wait for `.oxd-loading-spinner` to disappear** (`Wait For Spinner To Disappear`) before interacting with elements after navigation or form submission.
   - **All assertions (`Should Be Equal`, `Page Should Contain`, `Element Should Be Visible`, etc.) belong in `tests/*.robot`**, not inside page `.resource` files.