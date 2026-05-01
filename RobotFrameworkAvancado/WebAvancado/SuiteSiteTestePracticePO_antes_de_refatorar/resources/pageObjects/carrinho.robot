*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${CARRINHO_TITLE}            xpath=//*[@class="cart_quantity_delete"]
${CARRINHO_DELETEPRODUCT}    xpath=//*[@class="cart_quantity_delete"]
${CARRINHO_ALERT}            xpath=//*[@id="center_column"]/p[@class='alert alert-warning']
${CARRINHO_MESSAGE}          Your shopping cart is empty.

*** Keywords ***
Excluir o produto do carrinho
    Title Should Be    Order - My Shop
    Click Element    ${CARRINHO_DELETEPRODUCT}

Conferir se o carrinho fica vazio
    Wait Until Element Is Visible   ${CARRINHO_ALERT}
    Element Text Should Be          ${CARRINHO_ALERT}    ${CARRINHO_MESSAGE}