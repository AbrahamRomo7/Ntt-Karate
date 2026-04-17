@petstore
Feature: Gestión Independiente de Mascotas en PetStore

  Background:
    * url baseUrl
    * def data = read('classpath:data/mascotas.json')

  @create
  Scenario: Añadir una nueva mascota a la tienda
    Given path 'pet'
    And request data.nuevaMascota
    When method post
    Then status 200
    And match response.name == data.nuevaMascota.name

  @read
  Scenario: Consultar una mascota por su ID
    # Primero aseguramos que exista
    Given path 'pet'
    And request data.nuevaMascota
    When method post

    # Luego la consultamos
    Given path 'pet', data.nuevaMascota.id
    When method get
    Then status 200
    And match response.id == data.nuevaMascota.id

  @update
  Scenario: Actualizar el nombre y el estatus de una mascota
    # Paso de preparación
    Given path 'pet'
    And request data.nuevaMascota
    When method post

    # Paso de actualización
    Given path 'pet'
    And request data.mascotaActualizada
    When method put
    Then status 200
    And match response.name == "Rex Senior"
    And match response.status == "sold"

  @filter
  Scenario: Consultar mascotas modificadas por estatus "sold"
    Given path 'pet', 'findByStatus'
    And param status = 'sold'
    When method get
    Then status 200
    # Validamos que al menos recibimos una lista
    And match response == '#[]'