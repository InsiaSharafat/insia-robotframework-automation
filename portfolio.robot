*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${URL}          https://insia-portfolio.vercel.app/
${BROWSER}      Chrome

*** Test Cases ***
Open Homepage And Verify Title
    [Documentation]    Opens the portfolio site and checks the page title loads correctly.
    Open Browser    ${URL}    ${BROWSER}
    ${title}=    Get Title
    Should Contain    ${title}    Insia Sharafat
    [Teardown]    Close Browser

Fill And Submit Contact Form
    [Documentation]    Fills the contact form with valid data and verifies the success message appears.
    Open Browser    ${URL}    ${BROWSER}
    Input Text    id:contact-name    Insia Test
    Input Text    id:contact-email    insia@example.com
    Input Text    id:contact-message    This is a test message.
    Scroll Element Into View    xpath://button[contains(text(),'Send Message')]
    Click Element    xpath://button[contains(text(),'Send Message')]
    Wait Until Page Contains    Thank you! Your message has been noted    timeout=5s
    [Teardown]    Close Browser