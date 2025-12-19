@getUser
Feature: Buscar usuario

  @getUser_Id_Valido
  Scenario: Buscar usuario con ID válido
    * def createUser = call read('classpath:features/user/createUser.feature@createUser_OK')
    * def userId = createUser.userId

    Given url baseUrl
    And path '/usuarios', userId
    When method get
    Then status 200
    And match response ==
      """
      {
        "nome": "#string",
        "email": "#string",
        "password": "#string",
        "administrador": "#string",
        "_id": "#string"
      }
      """
    And print "Usuario encontrado."

  @getUser_Id_Invalido
  Scenario: Buscar usuario con ID inválido
    * def dataId = call read('classpath:features/helpers/dataGenerator.feature@generarIdUsuario')
    * def userId = dataId.id

    Given url baseUrl
    And path '/usuarios', userId
    When method get
    Then status 400
    And match response ==
      """
      {
        "message": "#string"
      }
      """
    And print "Usuario no encontrado."

  @getUser_Id_Vacio
  Scenario: Buscar usuario con formato de ID incorrecto
    * def userId = "123abc"

    Given url baseUrl
    And path '/usuarios', userId
    When method get
    Then status 400
    And match response ==
      """
      {
        "message": "#string"
      }
      """
    And print "El ID debe tener 16 caracteres alfanumericos."