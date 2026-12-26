*** Settings ***
Documentation    PIM employee search regression test.

Variables    ../../config/env_config.py
Variables    ../../test_data/users.json
Resource    ../../resources/common/browser.resource
Resource    ../../resources/pages/login_page.resource
Resource    ../../resources/pages/pim_page.resource
Suite Setup    Run Keywords    Open Application Browser    ${APP_URL}    AND    Login With Credentials    ${ADMIN_USERNAME}    ${ADMIN_PASSWORD}    AND    Wait For Dashboard
Suite Teardown    Close Application Browser


*** Test Cases ***
Search Employee By ID
    [Tags]    regression    pim
    Navigate To PIM
    Expand Employee Information Search
    Search By Employee ID    ${search_employee_id}
    ${employee_row}=    Get Employee Row Locator    ${search_employee_id}    Amelia    Brown
    Element Should Be Visible    ${employee_row}
