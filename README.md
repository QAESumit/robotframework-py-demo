# OrangeHRM Robot Framework Testing

## 5-Minute Onboarding for Junior SDETs

### Folder Layout

```
robotframework-py-demo/
├── .github/                # CI/CD workflows (GitHub Actions)
│   └── workflows/
├── config/                 # Environment configuration
│   └── env_config.py       # Python module for env vars
├── libraries/              # Custom Python helper libraries
│   └── custom_utils.py     # Utility functions
├── resources/              # Page objects and shared keywords
│   ├── common/             # Shared resources
│   │   └── browser.resource  # Browser setup/teardown
│   └── pages/              # Page Object resources
│       └── login_page.resource  # Login page locators/keywords
├── test_data/              # Static test data
│   └── users.json          # Test user data
├── tests/                  # Robot Framework test suites
│   ├── smoke/              # Smoke test cases
│   │   └── login.robot     # Login smoke tests
│   └── regression/         # Regression test cases
│       └── ...             # Regression tests
├── variables/              # Static test variables (if any)
└── .env.example            # Environment variable template
```

### Key Files

- **`resources/pages/login_page.resource`** - Page object with locators (`${USERNAME_INPUT}`, `${PASSWORD_INPUT}`, etc.) and reusable keywords (`Fill Login Credentials`, `Submit Login`, etc.)
- **`resources/common/browser.resource`** - Browser setup with `Open Application Browser` and `Close Application Browser` keywords
- **`tests/smoke/login.robot`** - Test cases that import the above resources via relative paths

### Running Tests

```bash
# Dry run to verify imports
robot --dryrun tests/

# Run smoke tests
robot tests/smoke/login.robot

# Full test run
robot tests/
```

### Adding New Tests

1. Create a new `.robot` file under `tests/smoke/` or `tests/regression/`
2. Import required resources using relative paths (`../../resources/...`)
3. Use explicit SeleniumLibrary prefixes for locators (`id:`, `name:`, `css:`, `xpath=`)
4. Use explicit waits (`Wait Until Element Is Visible`) instead of `Sleep`