Feature: Login as manager

  Scenario: Manager login returns valid token
    Given url baseUrl
    And path '/api/auth/login'
    And request { username: '#(managerUsername)', password: '#(managerPassword)' }
    When method post
    Then status 200
    And match response.token == '#string'
    And match response.type == 'Bearer'
