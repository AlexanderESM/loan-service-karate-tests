Feature: Auth - register and login client

  Scenario: Register a new client user
    Given url baseUrl
    And path '/api/auth/register'
    And request { username: '#(clientUsername)', password: '#(clientPassword)' }
    When method post
    Then status 201
    And match response.username == clientUsername
    And match response.role == 'ROLE_CLIENT'
    And match response.id == '#number'

  Scenario: Login with newly registered client
    * def reg = call read('classpath:loanservice/util/common.feature@register') { username: '#(clientUsername)', password: '#(clientPassword)' }

    Given url baseUrl
    And path '/api/auth/login'
    And request { username: '#(clientUsername)', password: '#(clientPassword)' }
    When method post
    Then status 200
    And match response.token == '#string'
    And match response.type == 'Bearer'
