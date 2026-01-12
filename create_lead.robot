*** Settings ***

Documentation           create new lead in Saleforce, verify and delete
Library                 QForce 
Library                 String
Library                 FakerLibrary

Suite Setup             Open Browser    about:blank    chrome
Suite Teardown          Close All Browsers

*** Variables ***
${login_url}               https://login.salesforce.com/
${secret}                  FU3KTO2OWY27HPVSPR7FPMCYODQ66ECT

        

*** Test Cases ***
Login to Salesforce
    [Documentation]        Login with MFA secret
    [Tags]                 login
    GoTo                   ${login_url}
    TypeText               Username                     ashwinibrdr6807@agentforce.com   
    TypeText               Password                     Sammu@2025                              
    ClickText              Log In

    
    ${mfa_code}=           GetOTP                      ashwinibrdr6807@agentforce.com        ${secret}    ${login_url}
    TypeSecret             Verification Code           ${mfa_code}
    ClickText              Verify

Create Lead
    [Documentation]        Create lead with all required data
    [Tags]                 Lead                        Create Lead
    
    LaunchApp              Sales
    ClickText              Leads
    VerifyText             List View
    ClickText              New
    VerifyText             New Lead
    UseModal               On
    ${firstname}=          Generate Random String      8            [LETTERS]

    ${lastname}=           Generate Random String      8            [LETTERS]
        
    ${address}=            FakerLibrary.Address
    PickList               Salutation                  Mrs. 
    TypeText               First Name                  ${firstname}
    TypeText               Last Name                   ${lastname}
    TypeText               Company                     ${address}
    PickList               Lead Source                 Web
    

    
    

    ClickText              Save                        partial_match=False
    UseModal               Off
    Sleep                  2s


Validate the lead
    ClickText                 Details
    VerifyField               Lead Status                 Open      partial_match=True
    ${username}               Catenate    Mrs. ${firstname} ${lastname}                      
    VerifyField               Name        ${username}  
