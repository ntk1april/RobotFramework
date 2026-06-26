*** Settings ***
Documentation       Search for a product on an e-commerce website and add it to the cart.

Library             SeleniumLibrary

Suite Setup         Open Browser    ${URL}    ${BROWSER}
Suite Teardown      Close Browser


*** Variables ***
${URL}              https://www.allonline.7eleven.co.th/
${BROWSER}          chrome
${PRODUCT}          ตู้เย็น
${SEARCH_BOX}       id=search_id_form


*** Test Cases ***
Search Product And Add To Cart
    Wait Until Element Is Visible    ${SEARCH_BOX}
    Input Text    ${SEARCH_BOX}    ${PRODUCT}
    Press Keys    ${SEARCH_BOX}    RETURN

    Wait Until Page Contains Element    ${PRODUCT}
    Click Element    xpath=//*[@id="page"]/div[2]/div[2]/div/div/div[2]/div/div/div/div/div/div[3]/div[1]

    Wait Until Element Is Visible    ${ADD_TO_CART}
    Click Button    xpath=//*[@id="article-form"]/div[2]/div[2]/div[4]/div[1]/button


*** Keywords ***
Take Screenshot On Failure
    Capture Page Screenshot
