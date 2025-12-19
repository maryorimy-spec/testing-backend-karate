Feature: Generar data helper
  @generarEmail
  Scenario: Generar email
    * def uuid = java.util.UUID.randomUUID()
    * def email = "user.qa" + uuid + "@gmail.com"

  @generarIdUsuario
  Scenario: generarIdUsuarioValido
    * def id = java.util.UUID.randomUUID().toString().replaceAll('-','').substring(0,16)

  @generarUserRequest
  Scenario: generarUserRequest
    * def emailData = call read('classpath:features/helpers/dataGenerator.feature@generarEmail')
    * def user =
      """
      {
        "nome": "Usuario QA",
        "email": "#(emailData.email)",
        "password": "123456",
        "administrador": "true"
      }
      """
