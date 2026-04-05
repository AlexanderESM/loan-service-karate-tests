@ignore
Feature: Reusable auth helpers

  @register
  Scenario: register
    Given url baseUrl
    And path '/api/auth/register'
    And request { username: '#(username)', password: '#(password)' }
    When method post

  @login
  Scenario: login
    Given url baseUrl
    And path '/api/auth/login'
    And request { username: '#(username)', password: '#(password)' }
    When method post
    * def token = response.token

  @registerAndLogin
  Scenario: registerAndLogin
    Given url baseUrl
    And path '/api/auth/register'
    And request { username: '#(username)', password: '#(password)' }
    When method post

    Given url baseUrl
    And path '/api/auth/login'
    And request { username: '#(username)', password: '#(password)' }
    When method post
    * def token = response.token

  @loginManager
  Scenario: loginManager
    Given url baseUrl
    And path '/api/auth/login'
    And request { username: '#(managerUsername)', password: '#(managerPassword)' }
    When method post
    * def token = response.token

  @loginAdmin
  Scenario: loginAdmin
    Given url baseUrl
    And path '/api/auth/login'
    And request { username: '#(adminUsername)', password: '#(adminPassword)' }
    When method post
    * def token = response.token
