*** Settings ***
Documentation        # Elementos e Ações da pagina de login

Library    Browser
Resource       ../env.robot


*** Keywords ***
Submit login form    
    [Arguments]        ${user}

    Fill Text    css=input[name=user-name]    ${user}[name]
    Fill Text    css=input[name=password]     ${user}[password]

    Click        css=input[name=login-button]




Notice should be
    [Arguments]     ${expected_text}
    Wait For Elements State        xpath=//div[@class='app_logo'][contains(.,'Swag Labs')]       visible        5
    Get Text                       xpath=//div[@class='app_logo'][contains(.,'Swag Labs')]       equal          ${expected_text}



Submit invalid login form
    [Arguments]        ${user_2}

    Fill Text    css=input[name=user-name]    ${user_2}[name]
    Fill Text    css=input[name=password]     ${user_2}[password]

    Click        css=input[name=login-button]


Notice two should be
    [Arguments]     ${expected_text}
    Wait For Elements State        css=h3[data-test=error]       visible        5
    Get Text                       css=h3[data-test=error]       equal          ${expected_text}
