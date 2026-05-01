*** Settings ***
Documentation    Testes automatizados na Amazon.com.br
Resource        amazon_resources.resource
Test Setup     Abrir o navegador
Test Teardown  Fechar o navegador

*** Test Cases ***
Caso 01 - Acesso ao menu "Games"
    [Documentation]    Acesso ao menu Games e verificação
    ...                e verifica se o menu está visível
    [Tags]    menus  categorias
    Acessar a home page do site "https://www.amazon.com.br"
    Verificar se o título da página fica "Amazon.com.br | Tudo pra você, de A a Z."
    Entrar no menu "Games"
    Verificar se aparece a frase "Games e Consoles"
    Verificar se o título da página fica "Games e Consoles | Amazon.com.br"
    Verificar se aparece a categoria "Xbox Series X e S"

Caso 02 - Pesquisa de um Produto
    [Documentation]    Busca de um produto específico
    [Tags]    busca_produtos  lista_busca
    ${NOME_PRODUTO}    Set Variable    Xbox Series S
    Acessar a home page do site "https://www.amazon.com.br"
    Verificar se o título da página fica "Amazon.com.br | Tudo pra você, de A a Z."
    Digitar o nome de produto "${NOME_PRODUTO}" no campo de pesquisa
    Clicar no botão de pesquisa
    Verificar se o resultado da pesquisa esta listando o produto "${NOME_PRODUTO}"

Caso de Teste 03 - Adicionar Produto no Carrinho
    [Documentation]    Esse teste verifica a adição de um produto no carrinho de compras
    [Tags]             adicionar_carrinho
    ${NOME_PRODUTO}    Set Variable    Xbox Series S
    Acessar a home page do site "https://www.amazon.com.br"
    Digitar o nome de produto "${NOME_PRODUTO}" no campo de pesquisa
    Clicar no botão de pesquisa
    Verificar se o resultado da pesquisa esta listando o produto "${NOME_PRODUTO}"
    Adicionar o produto "${NOME_PRODUTO}" no carrinho
    Verificar se o produto "${NOME_PRODUTO}" foi adicionado com sucesso
 
Caso de Teste 04 - Remover Produto do Carrinho
    [Documentation]    Esse teste verifica a remoção de um produto no carrinho de compras
    [Tags]             remover_carrinho
    ${NOME_PRODUTO}    Set Variable    Xbox Series S
    Acessar a home page do site "https://www.amazon.com.br"
    Digitar o nome de produto "${NOME_PRODUTO}" no campo de pesquisa
    Clicar no botão de pesquisa
    Verificar se o resultado da pesquisa esta listando o produto "${NOME_PRODUTO}"
    Adicionar o produto "${NOME_PRODUTO}" no carrinho
    Verificar se o produto "${NOME_PRODUTO}" foi adicionado com sucesso
    Remover o produto "${NOME_PRODUTO}" do carrinho
    Verificar se o carrinho fica vazio