*** Settings ***
Library    RequestsLibrary
Library    Collections


*** Test Cases ***
Cenário: Cadastrar Usuário

    ${body}  Create Dictionary  
    ...  nome=Test User 4
    ...  email=test_user_4@robotcourses.com.br
    ...  password=test
    ...  administrador=false

    ${response}  POST  
    ...  url=https://serverest.dev/usuarios
    ...  json=${body}
    ...  expected_status=201

    Should Be Equal    ${response.json()['message']}    Cadastro realizado com sucesso
    Dictionary Should Contain Key    ${response.json()}     _id