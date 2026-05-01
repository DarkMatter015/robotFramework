*** Settings ***
Library    SeleniumLibrary
Library    String

*** Variables ***
${HOME_URL}            http://www.automationpractice.pl
${HOME_TITLE}          My Shop
${HOME_FIELD_SEARCH}   id=search_query_top
${HOME_BTN_SEARCH}     name=submit_search
${HOME_TOPMENU}        xpath=//*[@id="block_top_menu"]/ul
${HOME_PRODUCT}        xpath=(//img[@title='Printed Summer Dress'])[2]
${HOME_SELECTSIZE}     xpath=//select[@id='group_1']
${HOME_SIZE}           xpath=//*[@title="M"]
${HOME_BTN_ADDCART}    xpath=//*[@id="add_to_cart"]/button
${HOME_BTN_CHECKOUT}   xpath=//*[@id="layer_cart"]//a[@title="Proceed to checkout"]

*** Keywords ***
#### Ações
Acessar a página home do site
    Go To               ${HOME_URL}
    Wait Until Element Is Visible    ${HOME_TOPMENU}
    Title Should Be     ${HOME_TITLE}

Digitar o nome do produto "${PRODUTO}" no campo de pesquisa
    Input Text    ${HOME_FIELD_SEARCH}    ${PRODUTO}

Clicar no botão pesquisar
    Click Element       ${HOME_BTN_SEARCH}

Clicar no botão "Add to Cart" do produto
    Scroll Element Into View    ${HOME_PRODUCT}
    Wait Until Element Is Visible   ${HOME_PRODUCT}
    Click Element                   ${HOME_PRODUCT}
    Wait Until Element Is Visible   ${HOME_SELECTSIZE}
    Click Element                   ${HOME_SELECTSIZE}
    Click Element                   ${HOME_SIZE}
    Wait Until Element Is Visible   ${HOME_BTN_ADDCART}
    Click Button                    ${HOME_BTN_ADDCART}

Clicar no botão "Proceed to checkout"
    Wait Until Element Is Visible   ${HOME_BTN_CHECKOUT}
    Click Element                   ${HOME_BTN_CHECKOUT}

Adicionar o produto "${PRODUTO}" no carrinho
    Digitar o nome do produto "${PRODUTO}" no campo de pesquisa
    Clicar no botão pesquisar
    Clicar no botão "Add to Cart" do produto
    Clicar no botão "Proceed to checkout"