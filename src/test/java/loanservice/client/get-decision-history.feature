Feature: Get decision history for a loan application

  Background:
    * def auth = call read('classpath:loanservice/util/common.feature@registerAndLogin') { username: '#(clientUsername)', password: '#(clientPassword)' }
    * def token = auth.token

  Scenario: Get decisions array after async processing completes
    # create application
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + token
    And request read('classpath:test-data/approved-loan.json')
    When method post
    Then status 201
    * def appId = response.id

    # poll until final status
    * def finalStatuses = ['APPROVED', 'REJECTED', 'MANUAL_REVIEW', 'PROCESSING_FAILED']
    Given url baseUrl
    And path '/api/loan-applications', appId
    And header Authorization = 'Bearer ' + token
    And retry until finalStatuses.indexOf(response.status) >= 0
    When method get
    Then status 200

    # get decision history
    Given url baseUrl
    And path '/api/loan-applications', appId, 'decisions'
    And header Authorization = 'Bearer ' + token
    When method get
    Then status 200
    And match response == '#array'
    And assert response.length >= 1
    And match each response contains { applicationId: '#number', decisionType: '#string', reason: '#string' }
