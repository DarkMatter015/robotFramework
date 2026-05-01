*** Settings ***
Library        DiffLibrary
Library        OperatingSystem

*** Variables ***
${FILE_1}    ${CURDIR}/file1.txt
${FILE_2}    ${CURDIR}/file2.txt

*** Test Cases ***
Teste escrever em arquivos .TXT
    Escrever em arquivo    ${FILE_1}    Linha 1\nLinha 2\nLinha 3
    Escrever em arquivo    ${FILE_2}    Linha 1\nLinha 2\nLinha 3

Teste compara Arquivos
    Compara arquvios    ${FILE_1}    ${FILE_2}


*** Keywords ***
Escrever em arquivo
    [Arguments]    ${file_path}    ${content}
    Create File    ${file_path}    ${content}

Compara arquvios
    [Arguments]    ${file_1}    ${file_2}
    Diff Files    ${file_1}    ${file_2}