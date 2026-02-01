*** Settings ***
Documentation        #Aqui ficam as configurações da pagina 'carrinho'

Library        Browser
Resource       ../env.robot


*** Variables ***
${ICONE_CARRINHO}    css=a[data-test=shopping-cart-link]


*** Keywords ***

Entrando no carrinho compras
    Wait For Elements State          ${ICONE_CARRINHO}         visible       5
    Click                            ${ICONE_CARRINHO}
