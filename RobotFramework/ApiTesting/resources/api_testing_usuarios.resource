*** Settings ***
Library    RequestsLibrary
Library    String
Library    Collections

*** Variables ***

*** Keywords ***
Criar um usuário novo
    ${nome_aleatorio}    Generate Random String    length=4    chars=[LETTERS]
    ${nome_aleatorio}    Convert To Lower Case    ${nome_aleatorio}
    Set Test Variable    ${NOME}    ${nome_aleatorio}
    Set Test Variable    ${EMAIL}    ${nome_aleatorio}@teste.com.br
    Log    ${EMAIL}
    
Cadastrar o usuário criado na ServeRest
    [Arguments]    ${email}    ${status_code}
    &{body}    Create Dictionary    
    ...        nome=${NOME}     
    ...        email=${email}    
    ...        password=123    
    ...        administrador=true
    Log    ${body}

    Criar sessão na ServeRest
    ${resposta}    POST On Session
    ...    alias=ServeRest
    ...    url=/usuarios
    ...    json=${body}
    ...    expected_status=${status_code}
    Log    ${resposta.json()}

    IF    ${resposta.status_code} == 201
        Set Test Variable    ${ID_USUARIO}    ${resposta.json()["_id"]}
    END
    
    Set Test Variable    ${RESPOSTA}    ${resposta.json()}

Criar sessão na ServeRest
    &{headers}    Create Dictionary    accept=application/json    Content-Type=application/json
    Create Session    
    ...    alias=ServeRest    
    ...    url=https://serverest.dev    
    ...    headers=${headers}
     
    
Conferir se o usuário foi cadastrado corretamente
    Dictionary Should Contain Item    dictionary=${RESPOSTA}    key=message    value=Cadastro realizado com sucesso
    Dictionary Should Contain Key    dictionary=${RESPOSTA}    key=_id

Repetir cadastro do usuário
    Cadastrar o usuário criado na ServeRest    email=${EMAIL}    status_code=400

Verificar se a API não permite o cadastro
    Dictionary Should Contain Item    dictionary=${RESPOSTA}    key=message    value=Este email já está sendo usado

Consultar os dados do novo usuário
    ${resposta_consulta}    GET On Session
    ...    alias=ServeRest    
    ...    url=/usuarios/${ID_USUARIO}
    ...    expected_status=anything
    Set Test Variable    ${RESP_CONSULTA}    ${resposta_consulta.json()}
  
Conferir os dados retornados
    Log    ${RESP_CONSULTA}
    Dictionary Should Contain Item    dictionary=${RESP_CONSULTA}    key=nome    value=${NOME}
    Dictionary Should Contain Item    dictionary=${RESP_CONSULTA}    key=email    value=${EMAIL}
    Dictionary Should Contain Item    dictionary=${RESP_CONSULTA}    key=password    value=123
    Dictionary Should Contain Item    dictionary=${RESP_CONSULTA}    key=administrador    value=true
    Dictionary Should Contain Item    dictionary=${RESP_CONSULTA}    key=_id    value=${ID_USUARIO}

Realizar Login com o usuário
    [Arguments]    ${email}
    Consultar os dados do novo usuário
    Conferir os dados retornados

    &{body}    Create Dictionary
    ...    email=${email}
    ...    password=123
    Log    ${body}

    ${resposta_login}    POST On Session
    ...    alias=ServeRest
    ...    url=/login
    ...    json=${body}
    ...    expected_status=anything
    Log    ${resposta_login.json()}

    IF    ${resposta_login.status_code} == 200
        Set Test Variable    ${AUTH_USUARIO}    ${resposta_login.json()["authorization"]}
    END
    
    Set Test Variable    ${RESPOSTA_LOGIN}    ${resposta_login.json()}

Conferir se o Login ocorreu com sucesso
    Dictionary Should Contain Item    dictionary=${RESPOSTA_LOGIN}    key=message    value=Login realizado com sucesso
    Dictionary Should Contain Key    dictionary=${RESPOSTA_LOGIN}    key=authorization