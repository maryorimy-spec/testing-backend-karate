Feature: Registrar carrito

  Background:
    * url baseUrl

  @createCarrito_OK
  Scenario: Registrar carrito exitosamente con usuario
    # Iniciar sesión
    * def user = call read('classpath:features/login/authenticate.feature@loginNewUser')
    * def token = user.token
    * def userId = user.userId

    # Registrar carrito
    Given path "carrinhos"
    And header Authorization = token
    And request
      """
      {
        "produtos": [
          {
            "idProduto": "BeeJh5lz3k6kSIzA",
            "quantidade": 1
          }
        ]
      }
      """
    When method post
    Then status 201
    And print "Se registró el carrito con éxito."
