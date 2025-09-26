*** Settings ***
Documentation    Common variables used across the test suite for Practice Test Automation website.
...              Contains configuration variables and test data including:
...              - Browser configuration
...              - Application URL
...              - Test credentials (valid and invalid)
...              
...              Usage:
...              This resource file should be imported in test suites and keyword files
...              that need access to these common variables.

*** Variables ***
# Browser Configuration
${BROWSER}    chromium    # Browser to be used for testing (chromium, firefox, or webkit)

# Application URL
${URL}    https://practicetestautomation.com/practice-test-login/    # Base URL for the login page

# Valid Credentials
${VALID_USERNAME}    student        # Valid username for successful login tests
${VALID_PASSWORD}    Password123    # Valid password for successful login tests

# Invalid Credentials
${INVALID_USERNAME}    incorrectUser        # Invalid username for negative testing
${INVALID_PASSWORD}    incorrectPassword    # Invalid password for negative testing