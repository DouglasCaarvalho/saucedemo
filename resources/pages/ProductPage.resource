*** Settings ***
Documentation            # Aqui fica toda a lógica da tela 'PRODUTOS'

Library    Browser

Resource       ../env.robot


*** Variables ***

${BACKPACK_IMG}    css=img[data-test=inventory-item-sauce-labs-backpack-img]
${BACKPACK_BTN}    css=button[name=add-to-cart-sauce-labs-backpack]

${BIKE_IMG}        css=img[data-test=inventory-item-sauce-labs-bike-light-img]
${BIKE_BTN}        css=button[name=add-to-cart-sauce-labs-bike-light]

${SHIRT_IMG}       css=img[data-test=inventory-item-sauce-labs-bolt-t-shirt-img]
${SHIRT_BTN}       css=button[name=add-to-cart-sauce-labs-bolt-t-shirt]

${JACKET_IMG}      css=img[data-test=inventory-item-sauce-labs-fleece-jacket-img]
${JACKET_BTN}      css=button[name=add-to-cart-sauce-labs-fleece-jacket]

${ONESIE_IMG}      css=img[data-test=inventory-item-sauce-labs-onesie-img]
${ONESIE_BTN}      css=button[name=add-to-cart-sauce-labs-onesie]

${CART_LINK}       css=a[data-test=shopping-cart-link]
${CHECKOUT_BTN}    css=button[name=checkout]

${TIMEOUT}         5

*** Keywords ***

Encotrar produto 'BACKPACK'
    Wait For Elements State   ${BACKPACK_IMG}        visible        ${TIMEOUT}

Encotrar produto 'BIKE'
    Wait For Elements State   ${BIKE_IMG}            visible        ${TIMEOUT}

Encotrar produto 'SHIRT'
    Wait For Elements State   ${SHIRT_IMG}           visible        ${TIMEOUT}

Encotrar produto 'JACKET'
    Wait For Elements State   ${JACKET_IMG}          visible        ${TIMEOUT}

Encotrar produto 'ONESIE'
    Wait For Elements State   ${ONESIE_IMG}          visible        ${TIMEOUT}


Adicionar produtos 'BACKPACK' ao carrinho

    Click        ${BACKPACK_BTN}

Adicionar produtos 'BIKE' ao carrinho
    Click        ${BIKE_BTN}

Adicionar produtos 'SHIRT' ao carrinho
    Click        ${SHIRT_BTN}

Adicionar produtos 'JACKET' ao carrinho
    Click        ${JACKET_BTN}

Adicionar produtos 'ONESIE' ao carrinho
    Click        ${ONESIE_BTN}