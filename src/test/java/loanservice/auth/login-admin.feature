Feature: Login as admin

  Scenario: Admin login returns valid token
    Given url baseUrl
    And path '/api/auth/login'
    And request { username: '#(adminUsername)', password: '#(adminPassword)' }
    When method post
    Then status 200
    And match response.token == '#string'
    And match response.type == 'Bearer'
