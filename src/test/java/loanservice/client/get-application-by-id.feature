Feature: Get loan application by ID

  Background:
    * def auth = call read('classpath:loanservice/util/common.feature@registerAndLogin') { username: '#(clientUsername)', password: '#(clientPassword)' }
    * def token = auth.token

  Scenario: Get own application by ID returns 200
    # create an application first
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + token
    And request read('classpath:test-data/approved-loan.json')
    When method post
    Then status 201
    * def appId = response.id

    # fetch by id
    Given url baseUrl
    And path '/api/loan-applications', appId
    And header Authorization = 'Bearer ' + token
    When method get
    Then status 200
    And match response.id == appId
    And match response.applicantName == 'John Doe'
    And match response.status == '#string'
