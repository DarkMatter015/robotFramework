*** Settings ***
Resource    amazon_resources.resource
Library     SeleniumLibrary



*** Variables ***
${BROWSER}             chrome
${IMAGE_LOGO}          xpath://a[@id='nav-logo-sprites']
${INPUT_PESQUISAR}     twotabsearchtextbox  
${BUTTON_PESQUISAR}    nav-search-submit-button

*** Keywords ***

Dado que estou na home page da Amazon.com.br
    Acessar a home page do site "https://www.amazon.com.br"
    Verificar se o título da página fica "Amazon.com.br | Tudo pra você, de A a Z."

Quando acessar o menu "Games"
    Entrar no menu "Games"
    
Então o título da página deve ficar "Games e Consoles | Amazon.com.br"
    Verificar se o título da página fica "Games e Consoles | Amazon.com.br"
    
E o texto "Games e Consoles" deve ser exibido na página
    Verificar se aparece a frase "Games e Consoles"
    
E a categoria "Xbox Series X e S" deve ser exibida na página
    Verificar se aparece a categoria "Xbox Series X e S"

Quando pesquisar pelo produto "Xbox Series S"
    Digitar o nome de produto "Xbox Series S" no campo de pesquisa
    Clicar no botão de pesquisa
    
Então o título da página deve ficar "Amazon.com.br : Xbox Series S"
    Verificar se o título da página fica "Amazon.com.br : Xbox Series S"
    
E um produto da linha "Xbox Series S" deve ser mostrado na página
    Verificar se o resultado da pesquisa esta listando o produto "Xbox Series S"

Quando adicionar o produto "Xbox Series S" no carrinho
    Digitar o nome de produto "Xbox Series S" no campo de pesquisa
    Clicar no botão de pesquisa
    Verificar se o resultado da pesquisa esta listando o produto "Xbox Series S"
    Adicionar o produto "Xbox Series S" no carrinho

Então o produto "Xbox Series S" deve ser mostrado no carrinho
    Verificar se o produto "Xbox Series S" foi adicionado com sucesso

E existe o produto "Xbox Series S" no carrinho
    Quando adicionar o produto "Xbox Series S" no carrinho
    Então o produto "Xbox Series S" deve ser mostrado no carrinho

Quando remover o produto "Xbox Series S" do carrinho
    Remover o produto "Xbox Series S" do carrinho

Então o carrinho deve ficar vazio
    Verificar se o carrinho fica vazio