*** Settings ***    
Documentation            # Cenários de Testes "Carrinho de Compra".


Library    Browser

Resource    ../resources/base.resource


Test Setup        Start Session
Test Teardown     Take Screenshot


*** Test Cases ***

Verificar se os itens estão no carrinho

    [Tags]       carrinho
    
    # Go To    ${BASE_URL}

    ${user}       Create Dictionary    
    # ...    name=Douglas Carvalho    
    ...    name=standard_user   
    ...    password=secret_sauce




    Submit login form    ${user}
    Notice should be     Swag Labs


    # BACKPAK
    Encotrar produto 'BACKPACK'
    Adicionar produtos 'BACKPACK' ao carrinho


    # BEKI
    Encotrar produto 'BIKE'
    Adicionar produtos 'BIKE' ao carrinho


    # SHIRT
    Encotrar produto 'SHIRT'
    Adicionar produtos 'SHIRT' ao carrinho



    # JACKET
    Encotrar produto 'JACKET'
    Adicionar produtos 'JACKET' ao carrinho


    # ONESiE
    Encotrar produto 'ONESIE'
    Adicionar produtos 'ONESIE' ao carrinho


    # Entrando no Carrinho.
    Entrando no carrinho compras