*** Settings ***
Library    ./Libraries/CalcLibrary/calcNumbers.py

*** Test Cases ***
Soma dois numeros
    Soma "1" e "5"

Subtrai dois numeros
    Subtrai "7" e "3"

*** Keywords ***
Soma "${a}" e "${b}"
    ${res}    Soma    ${a}    ${b}

    Log    Res SOMA: ${res}    console=${True}

Subtrai "${a}" e "${b}"
    ${res}    Subtrai    ${a}    ${b}

    Log    Res SUBTRAÇÃO: ${res}    console=${True}