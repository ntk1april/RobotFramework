*** Settings ***
Documentation    Search for a product on an e-commerce website and add it to the cart.
Library          SeleniumLibrary

Suite Setup      Open Browser    ${URL}    ${BROWSER}
Suite Teardown   Close Browser


*** Variables ***
${URL}           https://www.allonline.7eleven.co.th/
${BROWSER}       chrome
${PRODUCT}       ตู้เย็น
${SEARCH_BOX}    css=#search_id_form > div > div.clearSearchWrapper > input
${ACCEPT_GDPR}   id=btn-accept-gdpr
${PRODUCT_ITEM}  xpath=//*[@id="page"]/div[2]/div[2]/div/div/div[2]/div/div/div/div/div/div[3]/div[1]/div/a[1]
${ADD_TO_CART}   xpath=//*[@id="article-form"]/div[2]/div[2]/div[4]/div[1]/button


*** Test Cases ***
Search Product And Add To Cart

    # Search product
    Wait Until Element Is Visible    ${SEARCH_BOX}    10s
    Wait Until Element Is Enabled    ${SEARCH_BOX}    10s

    Click Element    ${SEARCH_BOX}
    Input Text       ${SEARCH_BOX}    ${PRODUCT}
    Press Keys       ${SEARCH_BOX}    RETURN

    # Wait search result
    Wait Until Page Contains    ${PRODUCT}    10s

    # Wait for GDPR popup and accept it
    Wait Until Element Is Visible    ${ACCEPT_GDPR}    10s
    Click Element                    ${ACCEPT_GDPR}
    Sleep                            1s

    # Select product
    Wait Until Element Is Visible    ${PRODUCT_ITEM}    10s
    Click Element                    ${PRODUCT_ITEM}

    # Add to cart
    Wait Until Element Is Visible    ${ADD_TO_CART}    10s
    Click Button                     ${ADD_TO_CART}
    Sleep                            3s

    Capture Page Screenshot