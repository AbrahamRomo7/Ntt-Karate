@petstore
Feature: Gestión de Ciclo de Vida de Mascotas en PetStore

  Background:
    * url baseUrl
    * def data = read('classpath:data/mascotas.json')

  Scenario: Ciclo completo: Añadir, Consultar, Actualizar y Filtrar
    # 1. Añadir una mascota a la tienda
    Given path 'pet'
    And request data.nuevaMascota
    When method post
    Then status 200
    And match response.name == data.nuevaMascota.name

    # 2. Consultar la mascota ingresada previamente
    Given path 'pet', data.nuevaMascota.id
    When method get
    Then status 200
    And match response.id == data.nuevaMascota.id

    # 3. Actualizar el nombre y el estatus a "sold"
    Given path 'pet'
    And request data.mascotaActualizada
    When method put
    Then status 200
    And match response.name == "Rex Senior"
    And match response.status == "sold"

    # 4. Consultar mascota modificada por estatus
    Given path 'pet', 'findByStatus'
    And param status = 'sold'
    When method get
    Then status 200
    # Validar mascota en la lista de vendidos
    And match response[*].id contains data.nuevaMascota.id