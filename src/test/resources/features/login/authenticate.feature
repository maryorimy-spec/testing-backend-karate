Feature: Logearse con usuario

  @loginNewUser
  Scenario: Logearse con nuevo usuario
    * def user = call read('classpath:features/user/createUser.feature@createUser_OK')
    * def email = user.email
    * def password = user.password
    * def userId = user.userId


    Given url baseUrl
    And path 'login'
    And request
      """
      {
        "email": "#(email)",
        "password": "#(password)",
      }
      """
    When method post
    Then status 200
    And match response ==
      """
      {
        "message": "#string",
        "authorization": "#string"
      }
      """
    And print "Login realizado con éxito."

    * def token = response.authorization