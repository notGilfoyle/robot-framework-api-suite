*** Settings ***
Library    Collections

Library    ../../utils/schema_validator.py
Library    ../../utils/retry_helper.py

*** Keywords ***

Validate Status Code
    [Arguments]    ${response}    ${expected}

    Should Be Equal As Integers
    ...    ${response.status_code}
    ...    ${expected}


Validate Response Time
    [Arguments]    ${response}    ${max_time}

    Should Be True
    ...    ${response.elapsed.total_seconds()} < ${max_time}