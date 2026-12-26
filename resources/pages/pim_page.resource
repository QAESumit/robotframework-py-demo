*** Settings ***
Documentation    PIM employee search locators and reusable keywords.

Library    SeleniumLibrary


*** Variables ***
${PIM_NAVIGATION_LINK}             xpath=//a[.//span[normalize-space()='PIM']]
${EMPLOYEE_INFORMATION_HEADER}    xpath=//h5[normalize-space()='Employee Information']/parent::div
${EMPLOYEE_NAME_INPUT}             xpath=//div[contains(@class,'oxd-input-group')][.//label[normalize-space()='Employee Name']]//input
${EMPLOYEE_ID_INPUT}               xpath=//div[contains(@class,'oxd-input-group')][.//label[normalize-space()='Employee Id']]//input
${SEARCH_BUTTON}                   xpath=//button[normalize-space()='Search']
${PIM_LOADING_SPINNER}             css:.oxd-loading-spinner


*** Keywords ***
Navigate To PIM
    Click Element    ${PIM_NAVIGATION_LINK}
    Wait For Spinner To Disappear
    Wait Until Element Is Visible    ${EMPLOYEE_INFORMATION_HEADER}    30s

Expand Employee Information Search
    Click Element    ${EMPLOYEE_INFORMATION_HEADER}
    Wait Until Element Is Visible    ${EMPLOYEE_ID_INPUT}    10s

Search By Employee Name
    [Arguments]    ${employee_name}
    Wait Until Element Is Visible    ${EMPLOYEE_NAME_INPUT}    10s
    Input Text    ${EMPLOYEE_NAME_INPUT}    ${employee_name}
    ${employee_option}=    Set Variable    xpath=//div[@role='listbox']//div[@role='option']//span[contains(normalize-space(),'${employee_name}')]
    Wait Until Element Is Visible    ${employee_option}    10s
    Click Element    ${employee_option}
    Click Element    ${SEARCH_BUTTON}
    Wait For Spinner To Disappear

Search By Employee ID
    [Arguments]    ${employee_id}
    Wait Until Element Is Visible    ${EMPLOYEE_ID_INPUT}    10s
    Input Text    ${EMPLOYEE_ID_INPUT}    ${employee_id}
    Click Element    ${SEARCH_BUTTON}
    Wait For Spinner To Disappear

Wait For Spinner To Disappear
    Wait Until Element Is Not Visible    ${PIM_LOADING_SPINNER}    30s

Get Employee Row Locator
    [Arguments]    ${employee_id}    ${first_name}    ${last_name}
    ${row_locator}=    Set Variable    xpath=//div[@role='row'][.//div[normalize-space()='${employee_id}']][.//div[normalize-space()='${first_name}']][.//div[normalize-space()='${last_name}']]
    RETURN    ${row_locator}
