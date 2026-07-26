# Insia Portfolio — Selenium & Robot Framework Automation

Automation practice covering both **code-based** (Selenium) and **keyword-driven** (Robot Framework) testing approaches, targeting [insia-portfolio.vercel.app](https://insia-portfolio.vercel.app/).

## Project Overview

This project implements the same core scenarios in Robot Framework that were previously automated in Selenium (JavaScript), to compare code-based vs. keyword-driven automation styles hands-on.

## Tech Stack

- **Robot Framework** — keyword-driven test automation framework (Python-based)
- **SeleniumLibrary** — Robot Framework library that drives real browser actions
- **Python 3.14**

## Project Structure
insia-robotframework-automation/
├── portfolio.robot # Test cases
├── log.html # Auto-generated execution log (per run)
├── report.html # Auto-generated summary report (per run)
├── output.xml # Auto-generated raw results (per run)

## Test Cases (2)

1. **Open Homepage And Verify Title** — opens the site and confirms the page title contains "Insia Sharafat"
2. **Fill And Submit Contact Form** — fills the contact form with valid data, submits, and verifies the success message appears

## Running the Tests

Install dependencies (first time only):
```bash
pip install robotframework
pip install robotframework-seleniumlibrary
```

Run all tests:
```bash
python -m robot portfolio.robot
```

View results: open `report.html` (summary) or `log.html` (detailed step-by-step log) in a browser — both are generated automatically after every run, no extra setup needed.

## Key Debugging Notes

- Hit an `ElementClickInterceptedException` on the submit button, since it wasn't scrolled into view before Robot Framework attempted the click. Fixed with the built-in `Scroll Element Into View` keyword before `Click Element`.

## Selenium vs. Robot Framework — Reflection

Both approaches automated the same two scenarios successfully. Selenium (JavaScript) required writing custom code to work around issues like element click interception and visibility timing (e.g., `scrollIntoView`, forced JS clicks, explicit waits). Robot Framework hit a similar click-interception issue, but the fix was a single built-in keyword rather than custom logic — the syntax stayed closer to plain English throughout.

**Takeaway:** Robot Framework felt easier to read and write, since most fixes were just adding a keyword rather than writing new logic. Selenium gave more precise, code-level control when a custom workaround was needed.

## Author

Insia Sharafat — SQA Intern, DAFI LABS × Empradar