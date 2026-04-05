Feature: Login as client

  Background:
    * def result = call read('classpath:loanservice/util/common.feature@registerAndLogin') { username: '#(clientUsername)', password: '#(clientPassword)' }
    * def clientToken = result.token

  Scenario: Client token is valid JWT string
    * match clientToken == '#string'
    * assert clientToken.length > 10
