Feature: Cancel own loan application

  Background:
    * def auth = call read('classpath:loanservice/util/common.feature@registerAndLogin') { username: '#(clientUsername)', password: '#(clientPassword)' }
    * def token = auth.token

  Scenario: Cancel a NEW application returns 200
    # create application
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + token
    And request read('classpath:test-data/approved-loan.json')
    When method post
    Then status 201
    * def appId = response.id

    # cancel it immediately while still NEW
    Given url baseUrl
    And path '/api/loan-applications', appId, 'cancel'
    And header Authorization = 'Bearer ' + token
    When method post
    Then status 200
    And match response.applicationId == appId
    And match response.newStatus == 'CANCELLED'
