Feature: Negative - client cannot access manager endpoints

  Background:
    * def auth = call read('classpath:loanservice/util/common.feature@registerAndLogin') { username: '#(clientUsername)', password: '#(clientPassword)' }
    * def clientToken = auth.token

  Scenario: Client accessing manager list endpoint returns 403
    Given url baseUrl
    And path '/api/manager/loan-applications'
    And header Authorization = 'Bearer ' + clientToken
    When method get
    Then status 403

  Scenario: Client accessing manager decision endpoint returns 403
    Given url baseUrl
    And path '/api/manager/loan-applications/1/decision'
    And header Authorization = 'Bearer ' + clientToken
    And request { decisionType: 'APPROVE', reason: 'PASSED_SCORING', comment: 'Hack attempt' }
    When method post
    Then status 403

  Scenario: Client accessing manager issue endpoint returns 403
    Given url baseUrl
    And path '/api/manager/loan-applications/1/issue'
    And header Authorization = 'Bearer ' + clientToken
    When method post
    Then status 403
