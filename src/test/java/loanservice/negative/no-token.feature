Feature: Negative - request without token

  Scenario: Create application without token returns 401
    Given url baseUrl
    And path '/api/loan-applications'
    And request read('classpath:test-data/approved-loan.json')
    When method post
    Then status 401

  Scenario: Get my applications without token returns 401
    Given url baseUrl
    And path '/api/loan-applications/my'
    When method get
    Then status 401

  Scenario: Manager endpoint without token returns 401
    Given url baseUrl
    And path '/api/manager/loan-applications'
    When method get
    Then status 401
