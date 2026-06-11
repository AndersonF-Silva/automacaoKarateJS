Feature: API Tests

  Scenario: Check soulsoundhifi.com.br availability
    Given url 'https://soulsoundhifi.com.br/'
    When method GET
    Then status 200
