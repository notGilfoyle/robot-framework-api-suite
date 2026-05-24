*** Settings ***
Library    RequestsLibrary
Library    Collections

Library    ../../utils/payload_generator.py
Library    ../../utils/logger.py

Resource    ../variables/dev.robot

*** Keywords ***

Create API Session

    Create Session
    ...    jsonplaceholder
    ...    ${BASE_URL}
    ...    timeout=${TIMEOUT}
    ...    verify=False


Get Users
    [Arguments]    ${endpoint}=/users

    ${response}=    GET On Session
    ...    jsonplaceholder
    ...    ${endpoint}

    Log Message    GET users executed

    RETURN    ${response}


Create Post
    [Arguments]    ${payload}

    ${headers}=    Create Dictionary
    ...    Content-Type=application/json

    ${response}=    POST On Session
    ...    jsonplaceholder
    ...    /posts
    ...    json=${payload}
    ...    headers=${headers}

    Log Message    POST executed

    RETURN    ${response}