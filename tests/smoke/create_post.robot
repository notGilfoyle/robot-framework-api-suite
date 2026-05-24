*** Settings ***
Resource    ../../resources/keywords/api_keywords.robot
Resource    ../../resources/keywords/validation_keywords.robot

Suite Setup    Create API Session

*** Test Cases ***

Create Dynamic Post
    [Tags]    smoke    api

    ${payload}=    Generate Post Payload

    Log    ${payload}

    ${response}=    Create Post
    ...    ${payload}

    Validate Status Code
    ...    ${response}
    ...    201

    Validate Response Time
    ...    ${response}
    ...    3

    ${json}=    Set Variable
    ...    ${response.json()}

    Validate Json Schema
    ...    ${json}
    ...    ${CURDIR}/../../schemas/post_schema.json

    Log    ${json}