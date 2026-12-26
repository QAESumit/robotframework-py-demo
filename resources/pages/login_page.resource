*** Settings ***
Documentation    Login page object: locators and reusable login keywords.

Library    SeleniumLibrary


*** Variables ***
${USERNAME_INPUT}        name:username
${PASSWORD_INPUT}        name:password
${LOGIN_BUTTON}          xpath=//button[normalize-space()='Login']
${LOGIN_ERROR_MESSAGE}   css=.oxd-alert-content-text
${DASHBOARD_HEADER}      xpath=//h6[normalize-space()='Dashboard']
${LOADING_SPINNER}       css=.oxd-loading-spinner


*** Keywords ***
Fill Login Credentials
    [Arguments]    ${username}    ${password}
    Wait Until Element Is Not Visible    ${LOADING_SPINNER}
    Wait Until Element Is Visible    ${USERNAME_INPUT}
    Wait Until Element Is Visible    ${PASSWORD_INPUT}
    Input Text    ${USERNAME_INPUT}    ${username}
    Input Password    ${PASSWORD_INPUT}    ${password}

Submit Login
    Click Element    ${LOGIN_BUTTON}

Login With Credentials
    [Arguments]    ${username}    ${password}
    Fill Login Credentials    ${username}    ${password}
    Submit Login

Wait For Login Error Message
    Wait Until Element Is Visible    ${LOGIN_ERROR_MESSAGE}

Wait For Dashboard
    Wait Until Element Is Visible    ${DASHBOARD_HEADER}