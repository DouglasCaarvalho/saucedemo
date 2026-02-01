*** Settings ***
Documentation        #Cenário de testes do 'PRODUTOS' do usuário.

Library    Browser

Resource    ../resources/base.resource

Test Setup        Start Session
Test Teardown     Take Screenshot


*** Test Cases ***
Deve encontrar o item 'Sauce Labs Backpack' e adicionar ao carrinho
    [Tags]       Backpack
    
    
    # Go To    ${BASE_URL}

    ${user}       Create Dictionary       
    ...    name=standard_user   
    ...    password=secret_sauce




    Submit login form    ${user}
    Notice should be     Swag Labs


    Encotrar produto 'BACKPACK'
    Adicionar produtos 'BACKPACK' ao carrinho




Deve poder encontrar o item 'Sauce Labs Bike Light' e adicionar ao carrinho

    [Tags]      bike
    
    # Go To    ${BASE_URL}

    ${user}       Create Dictionary    
    # ...    name=Douglas Carvalho    
    ...    name=standard_user   
    ...    password=secret_sauce




    Submit login form    ${user}
    Notice should be     Swag Labs


    # Encontrando o Item e adicionando o item no carrinho.
    Encotrar produto 'BIKE'
    Adicionar produtos 'BIKE' ao carrinho




Deve poder encontrar o item 'Sauce Labs Bolt T-Shirt' e adicionar ao carrinho

    [Tags]       Shirt
    
    
    # Go To    ${BASE_URL}

    ${user}       Create Dictionary    
    # ...    name=Douglas Carvalho    
    ...    name=standard_user   
    ...    password=secret_sauce




    Submit login form    ${user}
    Notice should be     Swag Labs




    # Encontrando o Item e adicionando o item no carrinho.
    Encotrar produto 'SHIRT'
    Adicionar produtos 'SHIRT' ao carrinho




Deve poder encontrar o item 'Sauce Labs Fleece Jacket' e adicionar ao carrinho
    
    [Tags]       Jacket
    
    
    # Go To    ${BASE_URL}

    ${user}       Create Dictionary    
    # ...    name=Douglas Carvalho    
    ...    name=standard_user   
    ...    password=secret_sauce




    Submit login form    ${user}
    Notice should be     Swag Labs




    # Encontrando o Item e adicionando o item no carrinho.
    Encotrar produto 'JACKET'
    Adicionar produtos 'JACKET' ao carrinho




Deve poder encontrar o item 'Sauce Labs Onesie' e adicionar ao carrinho
    
    [Tags]       Onesie
    
    
    # Go To    ${BASE_URL}

    ${user}       Create Dictionary    
    # ...    name=Douglas Carvalho    
    ...    name=standard_user   
    ...    password=secret_sauce




    Submit login form    ${user}
    Notice should be     Swag Labs




    # Encontrando o Item e adicionando o item no carrinho.
    Encotrar produto 'ONESIE'
    Adicionar produtos 'ONESIE' ao carrinho



    