*** Settings ***
Resource            ../resources/Resource.robot
Resource            ../resources/pageObjects/home.robot
Resource            ../resources/pageObjects/carrinho.robot
Resource            ../resources/pageObjects/sigin.robot
Resource            ../resources/pageObjects/createAccount.robot
Test Setup          Abrir navegador
Test Teardown       Fechar navegador

*** Test Cases ***
Caso de Teste com PO 01: Remover Produtos do Carrinho
    Acessar a página home do site
    Adicionar o produto "Printed Summer" no carrinho
    Excluir o produto do carrinho
    Conferir se o carrinho fica vazio

### EXERCÍCIO
Caso de Teste com PO 02: Adicionar Cliente
    Acessar a página home do site
    Clicar em "Sign in"
    Informar um e-mail válido
    Clicar em "Create an account"
    Preencher os dados obrigatórios
    Submeter cadastro
    Conferir se o cadastro foi efetuado com sucesso
