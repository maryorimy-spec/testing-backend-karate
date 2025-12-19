@createUser
Feature: Registrar usuario

  Background:
    * url baseUrl

  @createUser_OK
  Scenario: Registrar usuario exitosamente
    * def userData = call read('classpath:features/helpers/dataGenerator.feature@generarUserRequest')

    Given path "usuarios"
    And request userData.user
    When method post
    Then status 201
    And match response ==
      """
      {
        "message": "#string",
        "_id": "#string"
      }
      """
    And print "Se registró con éxito."

    * def userId = response._id

  @createUser_emailDuplicate_NO_OK
  Scenario: No permitir registrar usuario con email duplicado
    * def userData = call read('classpath:features/helpers/dataGenerator.feature@generarUserRequest')
    * def user = userData.user
    * def email = userData.user.email

    # Registrar usuario
    Given path "usuarios"
    And request user
    When method post
    Then status 201

    # Intentar registrar con el mismo correo
    Given path "usuarios"
    And request
      """
      {
        "nome": "Maryori QA Duplicado",
        "email": "#(email)",
        "password": "tester1",
        "administrador": "false"
      }
      """
    When method post
    Then status 400
    And match response ==
      """
      {
        "message": "#string"
      }
      """
    And print "No se puede registrar al usuario."
    And print "El email está siendo usado."

  @createUser_incompleteData_NO_OK
  Scenario: No permitir registrar el usuario con datos obligatorios incompletos
    * def uuid = java.util.UUID.randomUUID()
    * def emailData = call read('classpath:features/helpers/dataGenerator.feature@generarEmail')

    Given path "usuarios"
    And request
      """
      {
        "nome": "Maryori QA",
        "email": "#(emailData.email)"
      }
      """
    When method post
    Then status 400
    And match response ==
      """
      {
        "password": "#string",
        "administrador": "#string"
      }
      """
    And print "No se registró el usuario, faltan datos."
