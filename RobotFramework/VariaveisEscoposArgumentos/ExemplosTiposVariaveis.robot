*** Settings ***
Documentation   Exemplo de tipos de variáveis: SIMPLES, LISTAS e DICIONÁRIOS
*** Variables ***
#Simples
${SIMPLES}   Vamos ver os tipos de variáveis no robot!

#Tipo Lista (arrays) - separar itens com espaço duplo
@{FRUTAS}    morango   banana   maça   uva   abacaxi
@{SEXO}    masculino    feminino
@{MESES_DO_ANO}    Janeiro    Fevereiro    Março    Abril    Maio    Junho    Julho    Agosto    Setembro    Outubro    Novembro    Dezembro

#Tipo Dicionário (chave=valor) - separar cada chave=valor com espaço duplo

&{PESSOA}    nome=Lucas Camargo   email=lukinhas@exemplo.com.br   idade=19   sexo=${SEXO[0]}
&{MESES_DIAS_DO_ANO}    Janeiro=31   Fevereiro=28   Março=31   Abril=30   Maio=31   Junho=30   Julho=31   Agosto=31   Setembro=30   Outubro=31   Novembro=30   Dezembro=31

*** Test Cases ***
Caso de teste de exemplo 01
    Uma keyword qualquer 01

Caso de teste Lista
    Keyword lista MESES_DO_ANO

Caso de teste Dicionario
    Keyword dicionario MESES_DIAS_DO_ANO

*** Keywords ***
Uma keyword qualquer 01
    # Lendo um valor Simples
    Log    ${SIMPLES}

    # Lendo um item de uma Lista
    Log    Essa tem que ser maça: ${FRUTAS[0]} e essa tem que ser morango: ${FRUTAS[0]}

    # Lendo chaves de um Dicionário
    Log    Nome: ${PESSOA.nome} e email: ${PESSOA.email}
    Log    Pessoa: ${PESSOA}

Keyword lista MESES_DO_ANO
    Log To Console    ${MESES_DO_ANO}

Keyword dicionario MESES_DIAS_DO_ANO
    Log To Console    Janeiro: ${MESES_DIAS_DO_ANO.Janeiro}
    Log To Console    Fevereiro: ${MESES_DIAS_DO_ANO.Fevereiro}
    Log To Console    Março: ${MESES_DIAS_DO_ANO.Março}
    Log To Console    Abril: ${MESES_DIAS_DO_ANO.Abril}
    Log To Console    Maio: ${MESES_DIAS_DO_ANO.Maio}
    Log To Console    Junho: ${MESES_DIAS_DO_ANO.Junho}
    Log To Console    Julho: ${MESES_DIAS_DO_ANO.Julho}
    Log To Console    Agosto: ${MESES_DIAS_DO_ANO.Agosto}
    Log To Console    Setembro: ${MESES_DIAS_DO_ANO.Setembro}
    Log To Console    Outubro: ${MESES_DIAS_DO_ANO.Outubro}
    Log To Console    Novembro: ${MESES_DIAS_DO_ANO.Novembro}
    Log To Console    Dezembro: ${MESES_DIAS_DO_ANO.Dezembro}