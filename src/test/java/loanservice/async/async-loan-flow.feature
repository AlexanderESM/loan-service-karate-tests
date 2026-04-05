Feature: Async loan application end-to-end flow

  Background:
    * def auth = call read('classpath:loanservice/util/common.feature@registerAndLogin') { username: '#(clientUsername)', password: '#(clientPassword)' }
    * def token = auth.token
    * def finalStatuses = ['APPROVED', 'REJECTED', 'MANUAL_REVIEW', 'PROCESSING_FAILED']
    * configure retry = { count: 20, interval: 1000 }

  Scenario: Full async flow - create, poll, verify decision (approved profile)
    # Step 1: Create application
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + token
    And request read('classpath:test-data/approved-loan.json')
    When method post
    Then status 201
    And match response.status == 'NEW'
    * def appId = response.id

    # Step 2: Poll until final status
    Given url baseUrl
    And path '/api/loan-applications', appId
    And header Authorization = 'Bearer ' + token
    And retry until finalStatuses.indexOf(response.status) >= 0
    When method get
    Then status 200
    * def finalStatus = response.status
    * karate.log('Final status:', finalStatus)
    * assert finalStatuses.indexOf(finalStatus) >= 0

    # Step 3: Verify decision exists
    Given url baseUrl
    And path '/api/loan-applications', appId, 'decision'
    And header Authorization = 'Bearer ' + token
    When method get
    Then status 200
    And match response.applicationId == appId
    And match response.decisionType == '#string'
    And match response.reason == '#string'
    And match response.decidedAt == '#string'

  Scenario: Full async flow - rejected profile (low income, bad credit)
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + token
    And request read('classpath:test-data/rejected-low-income-loan.json')
    When method post
    Then status 201
    And match response.status == 'NEW'
    * def appId = response.id

    # Poll until final status
    Given url baseUrl
    And path '/api/loan-applications', appId
    And header Authorization = 'Bearer ' + token
    And retry until finalStatuses.indexOf(response.status) >= 0
    When method get
    Then status 200
    * def finalStatus = response.status
    * karate.log('Final status for rejected profile:', finalStatus)

    # Verify decision
    Given url baseUrl
    And path '/api/loan-applications', appId, 'decision'
    And header Authorization = 'Bearer ' + token
    When method get
    Then status 200
    And match response.applicationId == appId

  Scenario: Full async flow - borderline manual review profile
    Given url baseUrl
    And path '/api/loan-applications'
    And header Authorization = 'Bearer ' + token
    And request read('classpath:test-data/manual-review-loan.json')
    When method post
    Then status 201
    And match response.status == 'NEW'
    * def appId = response.id

    # Poll until final status
    Given url baseUrl
    And path '/api/loan-applications', appId
    And header Authorization = 'Bearer ' + token
    And retry until finalStatuses.indexOf(response.status) >= 0
    When method get
    Then status 200
    * def finalStatus = response.status
    * karate.log('Final status for borderline profile:', finalStatus)

    # Verify decision
    Given url baseUrl
    And path '/api/loan-applications', appId, 'decision'
    And header Authorization = 'Bearer ' + token
    When method get
    Then status 200
    And match response.applicationId == appId
