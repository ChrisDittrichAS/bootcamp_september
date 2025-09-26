*** Settings ***
Documentation    Keywords for login functionality at Practice Test Automation website.
...              Contains keywords for both positive and negative login test scenarios.
...              These keywords handle browser operations, form interactions, and verifications.
Library    Browser
Resource    ../variables/common.resource

*** Keywords ***
Open Login Page
    [Documentation]    Opens a new browser instance and navigates to the login page.
    ...    Creates a new browser instance using the browser specified in ${BROWSER} variable.
    ...    Waits for the page to load by verifying the heading is visible.
    New Browser    browser=${BROWSER}    headless=false
    New Page    ${URL}
    Wait For Elements State    h2    visible

Input Username
    [Documentation]    Enters the username into the username field.
    ...    Args:
    ...        username: The username to enter into the field
    [Arguments]    ${username}
    Fill Text    id=username    ${username}

Input Password
    [Documentation]    Enters the password into the password field.
    ...    Args:
    ...        password: The password to enter into the field
    [Arguments]    ${password}
    Fill Text    id=password    ${password}

Click Submit Button
    [Documentation]    Clicks the submit button to perform the login action.
    Scroll To Element    id=submit
    Click    id=submit

Verify Successful Login
    [Documentation]    Verifies that the login was successful.
    ...    Checks for the success message and confirms the URL redirect.
    ...    Fails if either the success message is not visible or the URL is incorrect.
    Wait For Elements State    text=Logged In Successfully    visible
    Get Url    ==    https://practicetestautomation.com/logged-in-successfully/

Verify Error Message
    [Documentation]    Verifies that the appropriate error message is displayed.
    ...    Args:
    ...        expected_error: The exact error message that should be displayed
    ...    Fails if the error message is not visible or doesn't match the expected text.
    [Arguments]    ${expected_error}
    Wait For Elements State    id=error    visible
    Get Text    id=error    ==    ${expected_error}