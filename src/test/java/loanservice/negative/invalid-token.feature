Feature: Negative - request with invalid token

  Scenario: Create application with invalid token returns 401
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer invalid.jwt.token.here'
    And request read('classpath:test-data/approved-loan.json')
    When method post
    Then status 401

  Scenario: Get my applications with invalid token returns 401
    Given url baseUrl
    And path '/api/loan-applications/my'
    And header Authorization = 'Bearer invalid.jwt.token.here'
    When method get
    Then status 401
