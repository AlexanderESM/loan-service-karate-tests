Feature: Manager - get all loan applications

  Background:
    * def mgrAuth = call read('classpath:loanservice/util/common.feature@loginManager')
    * def mgrToken = mgrAuth.token

  Scenario: Manager can list all applications
    Given url baseUrl
    And path '/api/manager/loan-applications'
    And header Authorization = 'Bearer ' + mgrToken
    And param page = 0
    And param size = 20
    When method get
    Then status 200
    And match response.content == '#array'
    And match response.totalElements == '#number'

  Scenario: Manager can filter applications by status
    Given url baseUrl
    And path '/api/manager/loan-applications'
    And header Authorization = 'Bearer ' + mgrToken
    And param status = 'NEW'
    And param page = 0
    And param size = 10
    When method get
    Then status 200
    And match response.content == '#array'
