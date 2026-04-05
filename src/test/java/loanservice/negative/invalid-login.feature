Feature: Negative - invalid login

  Scenario: Login with wrong password returns 401
    Given url baseUrl
    And path '/api/auth/login'
    And request { username: 'manager', password: 'wrongpassword' }
    When method post
    Then status 401

  Scenario: Login with non-existent user returns 401
    Given url baseUrl
    And path '/api/auth/login'
    And request { username: 'nonexistent_user_xyz', password: 'somepass' }
    When method post
    Then status 401
