Feature: Manager - manual decision on loan application

  Background:
    * def clientAuth = call read('classpath:loanservice/util/common.feature@registerAndLogin') { username: '#(clientUsername)', password: '#(clientPassword)' }
    * def clientToken = clientAuth.token
    * def mgrAuth = call read('classpath:loanservice/util/common.feature@loginManager')
    * def mgrToken = mgrAuth.token
    * def finalStatuses = ['APPROVED', 'REJECTED', 'MANUAL_REVIEW', 'PROCESSING_FAILED']
    * configure retry = { count: 20, interval: 1000 }

  Scenario: Manager approves a MANUAL_REVIEW application
    # Client creates application with borderline profile
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + clientToken
    And request read('classpath:test-data/manual-review-loan.json')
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

    # Manager makes manual decision (if MANUAL_REVIEW, approve it)
    * if (currentStatus != 'MANUAL_REVIEW') karate.abort()

    Given url baseUrl
    And path '/api/manager/loan-applications', appId, 'decision'
    And header Authorization = 'Bearer ' + mgrToken
    And request { decisionType: 'APPROVE', reason: 'PASSED_SCORING', comment: 'Manual approval by manager' }
    When method post
    Then status 200
    And match response.applicationId == appId
    And match response.decisionType == 'APPROVE'
    And match response.reason == 'PASSED_SCORING'
    And match response.decidedBy == '#string'
