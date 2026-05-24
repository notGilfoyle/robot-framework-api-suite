*** Settings ***
Resource    ../../resources/keywords/api_keywords.robot
Resource    ../../resources/keywords/validation_keywords.robot

Suite Setup    Create API Session

*** Test Cases ***

Validate Multiple Users
    [Tags]    regression    api

    [Template]    Validate User Endpoint

    /users
    /users/1
    /users/2

*** Keywords ***

Validate User Endpoint
    [Arguments]    ${endpoint}

    ${response}=    Get Users
    ...    ${endpoint}

    Validate Status Code
    ...    ${response}
    ...    200

    Flaky Validation
    ...    ${response.status_code}