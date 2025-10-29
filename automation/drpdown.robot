*** Settings ***
Documentation
Library     SeleniumLibrary


*** Variables ***
${url}      https://training.qaonlinetraining.com/testPage.php
${browser}  Chrome
${time}     10 seconds

*** Test Cases ***
RadioButton and Checkbox
    Perform Click on Button

Dropdown elements
    Select Value

Alert Test
    Alert click


*** Keywords ***
Perform Click on Button
    Open browser       ${url}   ${browser}
    Maximize browser window
    sleep       10
    Click Element       xpath:/html/body/form/input[5]
    Click Element       xpath:/html/body/form/input[9]

Select Value
    Select From List By Label       country     Ethiopia
    sleep   10
    Click Element       name:submit

Alert click
    Click Element       id:alert
    handle alert        accept
    sleep       10
    Click Element       id:confirm
    handle alert        dismiss




