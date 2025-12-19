Feature: Obtener usuarios

  Background:
    * url baseUrl

  @getAllUsers
  Scenario: Obtener lista de usuarios
    Given path "usuarios"
    When method get
    Then status 200
    And match response ==
      """
      {
        "quantidade": "#number",
        "usuarios": "#[]"
      }
      """
