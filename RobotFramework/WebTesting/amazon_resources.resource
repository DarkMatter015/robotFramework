*** Settings ***
Library    SeleniumLibrary



*** Variables ***
${BROWSER}             chrome
${IMAGE_LOGO}          xpath://a[@id='nav-logo-sprites']
${INPUT_PESQUISAR}     twotabsearchtextbox  
${BUTTON_PESQUISAR}    nav-search-submit-button

*** Keywords ***

Abrir o navegador
    Open Browser    browser=${BROWSER}
    Maximize Browser Window

Fechar o navegador
    Capture Page Screenshot
    Close Browser

Acessar a home page do site "${url}"
    Go To   url=${url}
    Wait Until Element Is Visible   locator=${IMAGE_LOGO}

Entrar no menu "${MENU}"
    Click Element   locator=xpath://a[normalize-space()='${MENU}']
    
Verificar se aparece a frase "${FRASE}"
    Wait Until Page Contains    text=${FRASE}

Verificar se o título da página fica "${TITULO_PAGINA}"
    Title Should Be    title=${TITULO_PAGINA}

Verificar se aparece a categoria "${NOME_CATEGORIA}"
    Element Should Be Visible    locator=xpath://span[@class='a-size-base-plus'][normalize-space()='${NOME_CATEGORIA}']

Digitar o nome de produto "${NOME_PRODUTO}" no campo de pesquisa
    Input Text    locator=${INPUT_PESQUISAR}    text=${NOME_PRODUTO}

Clicar no botão de pesquisa
    Click Element    locator=${BUTTON_PESQUISAR}

Verificar se o resultado da pesquisa esta listando o produto "${NOME_PRODUTO}"
    Wait Until Element Is Visible  locator=xpath://h2[@aria-label='${NOME_PRODUTO}']

Adicionar o produto "${NOME_PRODUTO}" no carrinho
    Click Element    locator=xpath://h2[@aria-label='${NOME_PRODUTO}']
    Wait Until Element Is Visible    locator=xpath://input[@id='add-to-cart-button']
    Click Element    locator=xpath://input[@id='add-to-cart-button']

Verificar se o produto "${NOME_PRODUTO}" foi adicionado com sucesso
    Wait Until Element Is Visible    locator=xpath://a[@id='nav-cart']
    Click Element    locator=xpath://a[@id='nav-cart']
    Wait Until Page Contains    text=${NOME_PRODUTO}

Remover o produto "${NOME_PRODUTO}" do carrinho
    Element Should Be Visible   locator=dom:document.querySelector("input[value='Excluir']")
    Get Element Attribute    locator=dom:document.querySelector("input[value='Excluir']")    attribute=aria-label
    Click Element    locator=dom:document.querySelector("input[value='Excluir']")

Verificar se o carrinho fica vazio
    Page Should Contain    text= foi removido de Carrinho de compras