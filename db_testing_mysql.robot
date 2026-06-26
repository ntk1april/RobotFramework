*** Settings ***
Library    DatabaseLibrary

*** Variables ***
${DB_NAME}    test_db
${DB_USER}    root
${DB_PASSWORD}    
${DB_HOST}    localhost

*** Test Cases ***
Connect To MySQL Database
    Connect To Database
    ...    db_module=pymysql
    ...    database=${DB_NAME}
    ...    user=${DB_USER}
    ...    password=${DB_PASSWORD}
    ...    host=${DB_HOST}  

Insert And Verify User
    Execute Sql String    INSERT INTO users (name, email) VALUES ('Robot', 'robot@test.com')
    ${result}=    Query    SELECT email FROM users WHERE name='Robot'
    Should Be Equal As Strings    ${result[0][0]}    robot@test.com

Update And Verify User
    Execute Sql String    UPDATE users SET name='Updated Robot' WHERE name='Robot'
    ${result}=    Query    SELECT name FROM users
    Should Be Equal As Strings    ${result[0][0]}    Updated Robot

Delete And Verify User
    Execute Sql String    DELETE FROM users WHERE name='Updated Robot'
    ${result}=    Query    SELECT COUNT(*) FROM users WHERE name='Updated Robot'
    Should Be Equal As Integers    ${result[0][0]}    0
