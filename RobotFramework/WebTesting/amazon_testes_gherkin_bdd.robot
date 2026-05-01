*** Settings ***
Documentation    Testes automatizados na Amazon.com.br
Resource        amazon_resources_gherkin_bdd.resource
Resource        amazon_resources.resource
Test Setup     Abrir o navegador
Test Teardown  Fechar o navegador

*** Test Cases ***
Caso 01 - Acesso ao menu "Games"
    [Documentation]    Acesso ao menu Games e verificação
    ...                e verifica se o menu está visível
    [Tags]    menus  categorias
    Dado que estou na home page da Amazon.com.br
    Quando acessar o menu "Games"
    Então o título da página deve ficar "Games e Consoles | Amazon.com.br"
    E o texto "Games e Consoles" deve ser exibido na página
    E a categoria "Xbox Series X e S" deve ser exibida na página


Caso 02 - Pesquisa de um Produto
    [Documentation]    Busca de um produto específico
    [Tags]    busca_produtos  lista_busca
    Dado que estou na home page da Amazon.com.br
    Quando pesquisar pelo produto "Xbox Series S"
    Então o título da página deve ficar "Amazon.com.br : Xbox Series S"
    E um produto da linha "Xbox Series S" deve ser mostrado na página

Caso de Teste 03 - Adicionar Produto no Carrinho
    [Documentation]    Esse teste verifica a adição de um produto no carrinho de compras
    [Tags]             adicionar_carrinho
    Dado que estou na home page da Amazon.com.br
    Quando adicionar o produto "Xbox Series S" no carrinho
    Então o produto "Xbox Series S" deve ser mostrado no carrinho
 
Caso de Teste 04 - Remover Produto do Carrinho
    [Documentation]    Esse teste verifica a remoção de um produto no carrinho de compras
    [Tags]             remover_carrinho
    Dado que estou na home page da Amazon.com.br
    E existe o produto "Xbox Series S" no carrinho
    Quando remover o produto "Xbox Series S" do carrinho
    Então o carrinho deve ficar vazio