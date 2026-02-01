*** Settings ***
Documentation            # Aqui estão as configurações da pagina de checklist

Library    Browser

Resource       ../env.resource

*** Keywords ***
Submit checklist form
    [Arguments]    ${user}

    Fill Text       css=input[name=firstName]    ${user}[firstname]
    Fill Text       css=input[name=lastName]    ${user}[lastname]
    Fill Text       css=input[name=postalCode]    ${user}[number]
    Click           css=input[name=continue]
    
    