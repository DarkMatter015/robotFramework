*** Settings ***
Library    SeleniumLibrary
Library    String

*** Variables ***
${LOGIN_BTN_SIGNIN}    xpath=//*[@id="header"]//*[@class="login"][contains(text(),"Sign in")]
${LOGIN_BTN_CREATEACCOUNT}    xpath=//*[@id="SubmitCreate"]

*** Keywords ***
Clicar em "Sign in"
    Click Element    ${LOGIN_BTN_SIGNIN}

Informar um e-mail válido
    Wait Until Element Is Visible   id=email_create
    ${EMAIL}                        Generate Random String
    Input Text                      id=email_create    ${EMAIL}@testerobot.com

Clicar em "Create an account"
    Click Button    ${LOGIN_BTN_CREATEACCOUNT}