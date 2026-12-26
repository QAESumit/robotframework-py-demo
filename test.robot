*** Settings ***
Library    SeleniumLibrary
Suite Setup    Open Browser    https://example.com    chrome
Suite Teardown    Close All Browsers

*** Test Cases ***
Example Domain Loads
    Title Should Be    Example Domain
