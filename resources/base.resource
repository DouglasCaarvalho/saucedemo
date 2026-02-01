*** Settings ***
Documentation           # Aqui ficará as configurações e entradas ao navegador.

Library    Browser

Resource   ./env.resource
Resource   pages/LoginPage.resource
Resource   pages/CheckPage.resource
Resource   pages/ProductPage.resource
Resource   pages/CarrinhoPage.resource



*** Keywords ***
Start Session

    New Browser     browser=chromium    headless=False
    New Page        ${BASE_URL}
    