Feature: Manager - issue an approved loan

  Background:
    * def clientAuth = call read('classpath:loanservice/util/common.feature@registerAndLogin') { username: '#(clientUsername)', password: '#(clientPassword)' }
    * def clientToken = clientAuth.token
    * def mgrAuth = call read('classpath:loanservice/util/common.feature@loginManager')
    * def mgrToken = mgrAuth.token
    * def finalStatuses = ['APPROVED', 'REJECTED', 'MANUAL_REVIEW', 'PROCESSING_FAILED']
    * configure retry = { count: 20, interval: 1000 }

  Scenario: Manager issues an APPROVED application
    # Client creates application with good profile
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + clientToken
    And request read('classpath:test-data/approved-loan.json')
    When method post
    Then status 201
    * def appId = response.id

    # Poll until final status
    Given url baseUrl
    And path '/api/loan-applications', appId
    And header Authorization = 'Bearer ' + clientToken
    And retry until finalStatuses.indexOf(response.status) >= 0
    When method get
    Then status 200
    * def currentStatus = response.status

    # Only issue if APPROVED
    * if (currentStatus != 'APPROVED') karate.abort()

    Given url baseUrl
    And path '/api/manager/loan-applications', appId, 'issue'
    And header Authorization = 'Bearer ' + mgrToken
    When method post
    Then status 200
    And match response.applicationId == appId
    And match response.previousStatus == 'APPROVED'
    And match response.newStatus == 'ISSUED'
