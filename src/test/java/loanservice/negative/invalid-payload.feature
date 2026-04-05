Feature: Negative - invalid loan application payload

  Background:
    * def auth = call read('classpath:loanservice/util/common.feature@registerAndLogin') { username: '#(clientUsername)', password: '#(clientPassword)' }
    * def token = auth.token

  Scenario: Invalid payload returns 400
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + token
    And request read('classpath:test-data/invalid-loan.json')
    When method post
    Then status 400

  Scenario: Empty body returns 400
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + token
    And request {}
    When method post
    Then status 400

  Scenario: Missing required fields returns 400
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + token
    And request { applicantName: 'Test' }
    When method post
    Then status 400

  Scenario: Requested amount below minimum returns 400
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + token
    And request { applicantName: 'Test User', age: 30, monthlyIncome: 5000, requestedAmount: 500, termMonths: 12, employmentStatus: 'EMPLOYED', creditHistoryStatus: 'GOOD' }
    When method post
    Then status 400

  Scenario: Term months below minimum returns 400
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + token
    And request { applicantName: 'Test User', age: 30, monthlyIncome: 5000, requestedAmount: 10000, termMonths: 3, employmentStatus: 'EMPLOYED', creditHistoryStatus: 'GOOD' }
    When method post
    Then status 400
