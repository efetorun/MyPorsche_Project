*** Settings ***
Library                  AppiumLibrary

*** Variables ***

${CHECK-BOX}   //android.widget.CheckBox[@resource-id="onboarding_gateKeeper_legalConsent_checkbox"]
${CONFIRM-CONTINUE-BUTTON}  //android.widget.Button
${ACCEPT_BUTTON}    xpath=//android.view.View[@resource-id="onboarding_gateKeeper_accept_analytics_btn"]/android.widget.Button
${ALLOW_BUTTON}    xpath=//android.widget.Button[@resource-id="com.android.permissioncontroller:id/permission_allow_button"]

*** Test Cases ***
Open_Application
   Open Application    http://localhost:4723    platformName=Android   deviceName=emulator-5556  appPackage=com.porsche.one  appActivity=de.porsche.product.MainActivity  automationName=UiAutomator2
   Wait Until Page Contains Element            ${CHECK-BOX}
   Click Element    ${CHECK-BOX}
   Click Element    ${CONFIRM-CONTINUE-BUTTON}
   Wait Until Element Is Visible    ${ACCEPT_BUTTON}    10s
   Click Element    ${ACCEPT_BUTTON}
   Wait Until Element Is Visible    ${ALLOW_BUTTON}
   Click Element    ${ALLOW_BUTTON}


