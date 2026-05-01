*** Settings ***
Documentation   Exemplo de uso de variáveis como argumentos em Keywords
Library    String
Library    OperatingSystem

*** Variables ***
&{PESSOA}       nome=May Fernandes   email=mayfernandes@exemplo.com.br   idade=20   sexo=feminino

*** Test Cases ***
Caso de teste de exemplo 01
    Uma keyword qualquer 01

Caso de teste formatacao de email
    ${EMAIL_FORMATADO}    Customizar email    Lucas    Camargo
    Log To Console    ${EMAIL_FORMATADO}

*** Keywords ***
Uma keyword qualquer 01
    Uma subkeyword com argumentos   Bruno Silva   bruno_silva@teste.com.br
    Uma subkeyword com argumentos   ${PESSOA.nome}   ${PESSOA.email}
    ${MENSAGEM_ALERTA}   Uma subkeyword com retorno   Bruno Silva   17
    Log     ${MENSAGEM_ALERTA}
    ${MENSAGEM_ALERTA}   Uma subkeyword com retorno   ${PESSOA.nome}   ${PESSOA.idade}
    Log     ${MENSAGEM_ALERTA}

Uma subkeyword com argumentos
    [Arguments]     ${NOME_USUARIO}   ${EMAIL_USUARIO}
    Log             Nome Usuário: ${NOME_USUARIO}
    Log             Email: ${EMAIL_USUARIO}

Uma subkeyword com retorno
    [Arguments]     ${NOME_USUARIO}   ${IDADE_USUARIO}
    ${MENSAGEM}     Set Variable If    ${IDADE_USUARIO} < 18    
    ...    Não autorizado! O usuário ${NOME_USUARIO} é menor de idade!   
    ...    OK! O usuário ${NOME_USUARIO} é maior de idade!
    RETURN        ${MENSAGEM}


Customizar email
    [Arguments]    ${NOME}    ${SOBRENOME}
    ${STRING_ALEATORIA}    Generate Random String
    # ${EMAIL}    Format String    {nome}{sobrenome}{string}@testerobot.com    nome=${NOME}    sobrenome=${SOBRENOME}    string=${STRING_ALEATORIA}
    ${EMAIL}    Set Variable    ${NOME}${SOBRENOME}${STRING_ALEATORIA}@testerobot.com
    RETURN    ${EMAIL}