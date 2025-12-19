Feature: Eliminar usuario

  Background:
    * url baseUrl

  @deleteUser_sinCarrito
  Scenario: Elimiar un usuario existente sin carrito asociado
    # Crear usuario
    * def createUser = call read('classpath:features/user/createUser.feature@createUser_OK')
    * def userId = createUser.userId

    # Eliminar usuario
    Given path '/usuarios', userId
    When method delete
    Then status 200
    And match response.message ==
      """
      {
        "message": "#string"
      }
      """
    And print "Usuario eliminado"

  @deleteUser_conCarrito
  Scenario: No permitir eliminar un usuario con carrito asociado
    # Registrar carrito a un usuario
    * def user = call read('classpath:features/carrito/createCarrito.feature@createCarrito_OK')
    * def userId = user.userId

    # Intentar eliminar el usuario
    And path '/usuarios', userId
    When method delete
    Then status 400
    And match response ==
      """
      {
        "message": "#string",
        "idCarrinho": "#string"
      }
      """
    And print "El usuario no puede ser eliminado."

  @deleteUser_noExiste
  Scenario: No permitir eliminar un usuario inexistente
    * def dataId = call read('classpath:features/helpers/dataGenerator.feature@generarIdUsuario')
    * def userId = dataId.id

    Given path '/usuarios', userId
    When method delete
    Then status 200
    And print "El usuario no existe."
    And print "ID: ", userId

  #Sería más adecuado que retorne un 404 Not Found para indicar que no existe.


