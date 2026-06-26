*** Settings ***
Library     RequestsLibrary
Library     Collections


*** Variables ***
${BASE_URL}     https://jsonplaceholder.typicode.com


*** Test Cases ***
# GET - ดึงข้อมูลโพสต์ที่ ID = 1
GET Post By ID
    Create Session    jsonplaceholder    ${BASE_URL}
    ${response}=    GET On Session    jsonplaceholder    /posts/1
    Status Should Be    200    ${response}
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    title

# POST - สร้างโพสต์ใหม่
POST New Data
    Create Session    jsonplaceholder    ${BASE_URL}
    ${data}=    Create Dictionary    title=Robot    body=Testing    userId=1
    ${response}=    POST On Session    jsonplaceholder    /posts    json=${data}
    Status Should Be    201    ${response}

# PUT - แก้ไขข้อมูลโพสต์ที่ ID = 1
PUT Update Data
    Create Session    jsonplaceholder    ${BASE_URL}
    ${data}=    Create Dictionary    id=1    title=Updated Title    body=Updated Body    userId=1
    ${response}=    PUT On Session    jsonplaceholder    /posts/1    json=${data}
    Status Should Be    200    ${response}
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Value    ${json}    Updated Title

# DELETE - ลบโพสต์ที่ ID = 1
DELETE Post By ID
    Create Session    jsonplaceholder    ${BASE_URL}
    ${response}=    DELETE On Session    jsonplaceholder    /posts/1
    Status Should Be    200    ${response}
