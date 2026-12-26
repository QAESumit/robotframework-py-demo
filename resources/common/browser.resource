*** Settings ***
Documentation    Shared browser setup and teardown keywords.

Library    SeleniumLibrary
Variables    ../../config/env_config.py
Resource    ../pages/login_page.resource


*** Variables ***
${BROWSER}       Chrome


*** Keywords ***
Open Application Browser
    [Arguments]    ${url}
    IF    ${HEADLESS}
        Open Browser    ${url}    ${BROWSER}    options=add_argument("--headless=new"); add_argument("--window-size=1920,1080") ; add_argument("--no-sandbox"); add_argument("--disable-dev-shm-usage"); add_argument("--disable-gpu")
    ELSE
        Open Browser    ${url}    ${BROWSER}
    END
    Maximize Browser Window
    Wait Until Element Is Visible    ${USERNAME_INPUT}    60s

Close Application Browser
    Close All Browsers