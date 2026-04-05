Feature: Create loan application

  Background:
    * def auth = call read('classpath:loanservice/util/common.feature@registerAndLogin') { username: '#(clientUsername)', password: '#(clientPassword)' }
    * def token = auth.token

  Scenario: Create a valid loan application returns 201 with status NEW
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + token
    And request read('classpath:test-data/approved-loan.json')
    When method post
    Then status 201
    And match response.id == '#number'
    And match response.applicantName == 'John Doe'
    And match response.age == 30
    And match response.monthlyIncome == 80000.0
    And match response.requestedAmount == 50000.0
    And match response.termMonths == 12
    And match response.employmentStatus == 'EMPLOYED'
    And match response.creditHistoryStatus == 'GOOD'
    And match response.status == 'NEW'
    And match response.createdAt == '#string'
    And match response.updatedAt == '#string'
    And match response.createdBy == '#string'
    And match response.issuedBy == '#? _ == null'
    And match response.issuedAt == '#? _ == null'
