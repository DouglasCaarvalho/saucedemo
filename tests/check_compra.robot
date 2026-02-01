*** Settings ***
Documentation        #Cenário de testes do 'CHEKC FINALIZAR COMPRA' do usuário.

Library    Browser

Resource    ../resources/base.resource


Test Setup        Start Session
Test Teardown     Take Screenshot


*** Test Cases ***
Verificar as informações na page 'checkout'
    [Tags]       checkout
    
    # Go To    ${BASE_URL}

    ${user}       Create Dictionary    
    # ...    name=Douglas Carvalho    
    ...    name=standard_user   
    ...    password=secret_sauce



    Submit login form    ${user}
    Notice should be     Swag Labs


    # ================================== #
    #  Submiter os produto no carrinho   #
    # ================================== #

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


    # Achando o botão checklist.
    Wait For Elements State        css=button[name=checkout]                  visible        5
    Click                          css=button[name=checkout]

    # Submetendo o formulario checklist
    ${user}    Create Dictionary    
    ...    firstname=Douglas    
    ...    lastname=carvalho    
    ...    number=11994958619

    Submit checklist form    ${user}

   

Verificar a nota entes de finalizar a compra

    [Tags]       checkout
    
    # Go To    ${BASE_URL}

    ${user}       Create Dictionary    
    # ...    name=Douglas Carvalho    
    ...    name=standard_user   
    ...    password=secret_sauce



    Submit login form    ${user}
    Notice should be     Swag Labs

    # ================================== #
    #  Submiter os produto no carrinho   #
    # ================================== #

    # BACKPAK
    Wait For Elements State        css=img[data-test=inventory-item-sauce-labs-backpack-img]              visible       5
    Click                          css=button[name=add-to-cart-sauce-labs-backpack] 


    # BEKI
    Wait For Elements State        css=img[data-test=inventory-item-sauce-labs-bike-light-img]            visible       5
    Click                          css=button[name=add-to-cart-sauce-labs-bike-light]


    # SHIRT
    Wait For Elements State        css=img[data-test=inventory-item-sauce-labs-bolt-t-shirt-img]          visible       5
    Click                          css=button[name=add-to-cart-sauce-labs-bolt-t-shirt]




    # JACKET
    Wait For Elements State        css=img[data-test=inventory-item-sauce-labs-fleece-jacket-img]         visible       5
    Click                          css=button[name=add-to-cart-sauce-labs-fleece-jacket]


    # ONESiE
    Wait For Elements State        css=img[data-test=inventory-item-sauce-labs-onesie-img]                visible       5
    Click                          css=button[name=add-to-cart-sauce-labs-onesie]


    # Entrando no Carrinho.
    Entrando no carrinho compras


    # Achando o botão checklist.
    Wait For Elements State        css=button[name=checkout]                  visible        5
    Click                          css=button[name=checkout]


    ${user}    Create Dictionary    
    ...    firstname=Douglas    
    ...    lastname=carvalho    
    ...    number=11994958619

    Submit checklist form    ${user}

   
   
   Wait For Elements State         css=span[data-test=title]                   visible        5

   Wait For Elements State         css=div[data-test=total-label]              visible        5

   Log                             css=div[data-test=total-label]
   
   Click                           css=button[name=finish]