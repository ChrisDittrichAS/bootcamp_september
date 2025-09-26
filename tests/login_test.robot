*** Settings ***
Documentation    Test suite for validating login functionality at Practice Test Automation website.
...              Contains both positive and negative test scenarios to verify:
...              - Successful login with valid credentials
...              - Error handling for invalid username
...              - Error handling for invalid password
...              - Error handling for empty fields
...
...              Test Setup: Opens a new browser for each test
...              Test Teardown: Closes browser after each test
Resource    ../resources/keywords/login_keywords.resource
Test Setup    Open Login Page
Test Teardown    Close Browser

*** Test Cases ***
Successful Login
    [Documentation]    Verifies that a user can successfully log in with valid credentials.
    ...    Test Steps:
    ...    1. Enter valid username: ${VALID_USERNAME}
    ...    2. Enter valid password: ${VALID_PASSWORD}
    ...    3. Click submit button
    ...    4. Verify successful login message and URL
    Input Username    ${VALID_USERNAME}
    Input Password    ${VALID_PASSWORD}
    Click Submit Button
    Verify Successful Login

Login With Invalid Username
    [Documentation]    Verifies that appropriate error message is shown when using invalid username.
    ...    Test Steps:
    ...    1. Enter invalid username: ${INVALID_USERNAME}
    ...    2. Enter valid password: ${VALID_PASSWORD}
    ...    3. Click submit button
    ...    4. Verify error message: "Your username is invalid!"
    Input Username    ${INVALID_USERNAME}
    Input Password    ${VALID_PASSWORD}
    Click Submit Button
    Verify Error Message    Your username is invalid!

Login With Invalid Password
    [Documentation]    Verifies that appropriate error message is shown when using invalid password.
    ...    Test Steps:
    ...    1. Enter valid username: ${VALID_USERNAME}
    ...    2. Enter invalid password: ${INVALID_PASSWORD}
    ...    3. Click submit button
    ...    4. Verify error message: "Your password is invalid!"
    Input Username    ${VALID_USERNAME}
    Input Password    ${INVALID_PASSWORD}
    Click Submit Button
    Verify Error Message    Your password is invalid!

Login With Empty Username
    [Documentation]    Verifies that appropriate error message is shown when username is empty.
    ...    Test Steps:
    ...    1. Leave username field empty
    ...    2. Enter valid password: ${VALID_PASSWORD}
    ...    3. Click submit button
    ...    4. Verify error message: "Your username is invalid!"
    Input Password    ${VALID_PASSWORD}
    Click Submit Button
    Verify Error Message    Your username is invalid!

Login With Empty Password
    [Documentation]    Verifies that appropriate error message is shown when password is empty.
    ...    Test Steps:
    ...    1. Enter valid username: ${VALID_USERNAME}
    ...    2. Leave password field empty
    ...    3. Click submit button
    ...    4. Verify error message: "Your password is invalid!"
    Input Username    ${VALID_USERNAME}
    Click Submit Button
    Verify Error Message    Your password is invalid!