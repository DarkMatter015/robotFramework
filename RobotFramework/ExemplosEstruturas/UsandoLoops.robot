*** Settings ***
Documentation   Vamos aprender a fazer LOOPS usando o Robot Framework!!

*** Variables ***
### Indíce da lista          0      1        2       3       4       5
@{MINHA_LISTA_DE_FRUTAS}   maça  abacaxi  banana  morango  laranja  uva
@{LISTA_NUMEROS}    10    26    44    4    5    61    97    80    9    111

*** Test Case ***
Teste de REPEAT KEYWORD
    [Documentation]  Chama uma mesma keyword várias vezes
    Usando Repeat keyword

Teste de FOR do tipo IN RANGE
    [Documentation]  Faz um loop dentro de um intervalo que você passar
    Usando FOR IN RANGE

Teste de FOR do tipo IN
    [Documentation]  Faz um loop percorrendo a lista que você passar
    Usando FOR IN

Teste de FOR do tipo IN ENUMERATE
    [Documentation]  Faz um loop percorrendo a lista que você passar e percorre o indíce da lista
    Usando FOR IN ENUMERATE

Teste de Sair do FOR
    [Documentation]  Você controla quando o FOR deve se encerrar antes de terminar todos os LOOPS
    Usando FOR IN com EXIT FOR LOOP IF

Teste percorre números
    Precorre lista FOR



*** Keywords ***
Usando Repeat keyword
    Log To Console  ${\n}
    Repeat Keyword    8x    Log To Console    Minha repetição da keyword!!!

Usando FOR IN RANGE
    Log To Console  ${\n}
    FOR  ${CONTADOR}   IN RANGE  0   5
        Log To Console    Minha posição agora é: ${CONTADOR}
        Log   Minha posição agora é: ${CONTADOR}
    END

Usando FOR IN
    Log To Console    ${\n}
    FOR  ${FRUTA}   IN  @{MINHA_LISTA_DE_FRUTAS}
        Log To Console    Minha fruta é: ${FRUTA}!
        No Operation
    END

Usando FOR IN ENUMERATE
    Log To Console    ${\n}
    FOR   ${INDICE}   ${FRUTA}   IN ENUMERATE   @{MINHA_LISTA_DE_FRUTAS}
        Log To Console    Minha fruta é: ${INDICE} --> ${FRUTA}!
        No Operation
    END

Usando FOR IN com EXIT FOR LOOP IF
    Log To Console    ${\n}
    FOR   ${INDICE}   ${FRUTA}   IN ENUMERATE   @{MINHA_LISTA_DE_FRUTAS}
        Log To Console    Minha fruta é: ${INDICE} --> ${FRUTA}!
        Exit For Loop If    '${FRUTA}'=='banana'
        # IF    '${FRUTA}'=='banana'
        #     Exit For Loop
        # END
    END

Precorre lista FOR
    Log To Console    ${\n}
    FOR    ${NUMERO}    IN    @{LISTA_NUMEROS}
        # Run Keyword If    ${NUMERO} == 5 or ${NUMERO} == 10    Log To Console   Eu sou o número ${NUMERO}!
        # ...    ELSE    Log To Console    Eu não sou o número 5 e nem o 10!
        
        # IF    ${NUMERO} == 5
        #     Log    Eu sou o número ${NUMERO}!
        #     Log To Console   Eu sou o número ${NUMERO}!
        # ELSE IF    ${NUMERO} == 10
        #     Log    Eu sou o número ${NUMERO}!
        #     Log To Console   Eu sou o número ${NUMERO}!
        # ELSE
        #     Log    Eu não sou o número 5 e nem o 10!
        #     Log To Console    Eu não sou o número 5 e nem o 10!
        # END

        # IF  ${numero} == 5 or ${numero} == 10
        #    Log To Console    Eu sou o número ${numero}!
        # ELSE
        #     Log To Console    Eu não sou o número 5 e nem o 10!
        # END

        IF  ${numero} in (5, 10)
            Log To Console    Eu sou o número ${numero}!
        ELSE
            Log To Console    Eu não sou o número 5 e nem o 10!
        END 
    END