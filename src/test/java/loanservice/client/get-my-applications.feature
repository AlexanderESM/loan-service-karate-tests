Feature: Get my loan applications

  Background:
    * def auth = call read('classpath:loanservice/util/common.feature@registerAndLogin') { username: '#(clientUsername)', password: '#(clientPassword)' }
    * def token = auth.token

  Scenario: List own applications with pagination
    # create an application first
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + token
    And request read('classpath:test-data/approved-loan.json')
    When method post
    Then status 201

    # list my applications
    Given url baseUrl
    And path '/api/loan-applications/my'
    And header Authorization = 'Bearer ' + token
    And param page = 0
    And param size = 20
    And param sort = 'createdAt,desc'
    When method get
    Then status 200
    And match response.content == '#array'
    And match response.totalElements == '#number'
    And match response.totalPages == '#number'
    And assert response.content.length >= 1
