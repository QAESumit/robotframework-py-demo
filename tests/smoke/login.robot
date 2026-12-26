*** Settings ***
Documentation    Login tests for OrangeHRM Open Source Demo.

Variables    ../../config/env_config.py
Resource    ../../resources/common/browser.resource
Resource    ../../resources/pages/login_page.resource
Test Setup        Open Application Browser    ${APP_URL}
Test Teardown     Close Application Browser


*** Variables ***
${INVALID_USER}     InvalidUser
${INVALID_PASS}     InvalidPass123


*** Test Cases ***
Successful Login Shows Dashboard
    Login With Credentials    ${ADMIN_USERNAME}    ${ADMIN_PASSWORD}
    Wait For Dashboard
    Element Text Should Be    ${DASHBOARD_HEADER}    Dashboard

Failed Login Shows Error Message
    Login With Credentials    ${INVALID_USER}    ${INVALID_PASS}
    Wait For Login Error Message
    Element Text Should Be    ${LOGIN_ERROR_MESSAGE}    Invalid credentials