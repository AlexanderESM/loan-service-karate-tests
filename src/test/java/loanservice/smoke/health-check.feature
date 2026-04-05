Feature: Health check smoke test

  Scenario: Actuator health endpoint returns UP
    Given url baseUrl
    And path '/actuator/health'
    When method get
    Then status 200
    And match response.status == 'UP'
