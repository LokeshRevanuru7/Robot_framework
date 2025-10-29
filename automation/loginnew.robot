*** Settings ***
Documentation  Testemonstration
Library  SeleniumLibrary
Test Setup          Open the url
Test Teardown       Close Browser
Resource        resource.robot
Test Template   Itlearn360 Login Code

*** Variables ***

${time}     10 seconds
${user}     Demo12
${pass}     Test123456

*** Test Cases ***
                        username    password
Invalid username        Demo1234    Test12345
Invalid password        Demo123     Test123456
Invalid characters      abc@loka    abc8247521777



*** Keywords ***
Itlearn360 Login Code

  [arguments]       ${username}     ${password}
    Maximize browser Window
    set selenium implicit wait  ${time}
    Click Element   id:loginlabel
    Input Text  id:user_login   ${username}
    Input Text  name:pwd    ${password}
    Click Element   name:wp-submit
#    ${alllinks}=    get element count   xpath://a
#    log to console  ${allliknks}
     Element Text Should be     xpath://*[@id="login-list"]/li[1]/a      Dashboard


