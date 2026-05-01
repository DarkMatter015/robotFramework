*** Settings ***
Library     SeleniumLibrary
Resource    ../Resource.robot

*** Variables ***
${CREATEACCOUNT_TITLEFORM}    xpath=//*[@id="account-creation_form"]//h3[contains(text(),"Your personal information")]
${CREATEACCOUNT_FIELD_GENDER}       id=id_gender1
${CREATEACCOUNT_FIELD_FIRSTNAME}     id=customer_firstname
${CREATEACCOUNT_FIELD_LASTNAME}     id=customer_lastname
${CREATEACCOUNT_FIELD_PASSWORD}     id=passwd
${CREATEACCOUNT_FIELD_ADDRESS}      id=address1
${CREATEACCOUNT_FIELD_CITY}         id=city
${CREATEACCOUNT_FIELD_STATE}        id=id_state
${CREATEACCOUNT_FIRSTNAME}          Lucas
${CREATEACCOUNT_LASTNAME}           Camargo
${CREATEACCOUNT_PASSWORD}           123456
${CREATEACCOUNT_BTN_SUBMIT}         submitAccount
${CREATEACCOUNT_TEXT}               xpath=//*[@id="center_column"]/p
${CREATEACCOUNT_TEXTMESSAGE}        Your account has been created.
${CREATEACCOUNT_HEADER_USERNAME}           xpath=//*[@id="header"]/div[2]//div[1]/a/span

*** Keywords ***
Preencher os dados obrigatórios
    Wait Until Element Is Visible   ${CREATEACCOUNT_TITLEFORM}
    Click Element                   ${CREATEACCOUNT_FIELD_GENDER}
    Input Text                      ${CREATEACCOUNT_FIELD_FIRSTNAME}     ${CREATEACCOUNT_FIRSTNAME}
    Input Text                      ${CREATEACCOUNT_FIELD_LASTNAME}      ${CREATEACCOUNT_LASTNAME}
    Input Text                      ${CREATEACCOUNT_FIELD_PASSWORD}      ${CREATEACCOUNT_PASSWORD}    
    ### No firefox ocorreu problema ao achar o listbox State, então coloquei um if para esperar
    ### pelo elemento quando for firefox
    # Run Keyword If    '${BROWSER}'=='firefox'  Wait Until Element Is Visible   id=id_state
    # Select From List By Index       id=id_state              9
    # Input Text                      id=postcode              12345
    # Input Text                      id=phone_mobile          99988877

Submeter cadastro
    Click Button    ${CREATEACCOUNT_BTN_SUBMIT}

### Conferências
Conferir se o cadastro foi efetuado com sucesso
    Wait Until Element Is Visible    ${CREATEACCOUNT_TEXT}
    Element Text Should Be           ${CREATEACCOUNT_TEXT}
    ...    ${CREATEACCOUNT_TEXTMESSAGE}
    Element Text Should Be           ${CREATEACCOUNT_HEADER_USERNAME}    ${CREATEACCOUNT_FIRSTNAME} ${CREATEACCOUNT_LASTNAME}