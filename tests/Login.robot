*** Settings ***
Documentation        #Cenário de testes do login do usuário.

Library    Browser

Resource    ../resources/base.resource


Test Setup        Start Session
Test Teardown     Take Screenshot


*** Test Cases ***
Deve poder logar com usuário cadastrado
    [Tags]    login
    
    
    # Go To    ${BASE_URL}
    ${user}       Create Dictionary    
    # ...    name=Douglas Carvalho    
    ...    name=standard_user   
    ...    password=secret_sauce


    Submit login form    ${user}
    Notice should be     Swag Labs





Não Deve poder logar com usuário invalido

    [Tags]    invalido
    
    
    # Go To    ${BASE_URL}

    ${user_2}       Create Dictionary    
    # ...    name=Douglas Carvalho    
    ...    name=standard_users   
    ...    password=secret_sauce




    Submit invalid login form    ${user_2}

    Notice two should be         Epic sadface: Username and password do not match any user in this service










