*** Settings ***
Documentation  Testemonstration
Library  SeleniumLibrary
Test Setup          Open the url
Test Teardown       Close Browser
Resource        resource.robot

*** Variables ***

${time}     10 seconds
${user}     Demo12
${pass}     Test123456

*** Test Cases ***
ElearningWebsite
    Itlearn360 Login Code


*** Keywords ***
Itlearn360 Login Code

  [arguments]       ${user}     ${pass}
    Maximize browser Window
    set selenium implicit wait  ${time}
    Click Element   id:loginlabel
    Input Text  id:user_login   ${user}
    Input Text  name:pwd    ${pass}
    Click Element   name:wp-submit
    ${alllinks}=    get element count   xpath://a
    log to console  ${allliknks}
