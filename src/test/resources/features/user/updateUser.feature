@updateUser
Feature: Actualizar usuario

  @updateUser_ID_Valido
  Scenario: Actualizar usuario exitosamente
    * def createUser = call read('classpath:features/user/createUser.feature@createUser_OK')
    * def userId = createUser.userId
    * def emailData = call read('classpath:features/helpers/dataGenerator.feature@generarEmail')

    Given url baseUrl
    And path '/usuarios', userId
    And request
      """
      {
        "nome": "Maryori QA actualizado",
        "email": "#(emailData.email)",
        "password": "teste",
        "administrador": "true"
      }
      """
    When method put
    Then status 200
    And match response ==
      """
      {
        "message": "#string"
      }
      """
    And print "El usuario se actualizó con éxito."

  @updateUser_ID_Invalido
  Scenario: Registrar usuario cuando no se encuentra el ID
    * def dataId = call read('classpath:features/helpers/dataGenerator.feature@generarIdUsuario')
    * def dataUser = call read('classpath:features/helpers/dataGenerator.feature@generarUserRequest')

    Given url baseUrl
    And path '/usuarios', dataId.userId
    And request dataUser.user
    When method put
    Then status 201
    And match response ==
      """
      {
        "message": "#string",
        "_id": "#string"
      }
      """
    And print "El usuario se registró."

  @updateUser_email_registrado
  Scenario: No permitir actualizar usuario con email ya registrado
    * def userA = call read('classpath:features/user/createUser.feature@createUser_OK')
    * def userB = call read('classpath:features/user/createUser.feature@createUser_OK')
    * def emailRegistradoA = userA.email
    * def userIdB = userB.userId

    Given url baseUrl
    And path '/usuarios', userIdB
    And request
      """
      {
        "nome": "Usuario QA actualizado",
        "email": "#(emailRegistradoA)",
        "password": "abcd123",
        "administrador": "true"
      }
      """
    When method put
    Then status 400
    And match response ==
      """
      {
        "message": "#string"
      }
      """
    And print "El email está siendo usado."

  @updateUser_campos_faltantes
  Scenario: No permitir actualizar usuario con campos obligatorios faltantes
    * def createUser = call read('classpath:features/user/createUser.feature@createUser_OK')
    * def userId = createUser.userId

    Given url baseUrl
    And path '/usuarios', userId
    And request
      """
      {
        "nome": "Usuario incompleto QA",
        "email": "userincompleto@gmail.com"
      }
      """
    When method put
    Then status 400
    And match response == '#object'
    And print "Los campos obligatorios están incompletos."
