# Automatización de Pruebas API PetStore con Karate DSL

Este proyecto contiene una suite de pruebas automatizadas para la API de PetStore, desarrollada utilizando **Karate DSL**. La solución se enfoca en la validación del ciclo de vida de las mascotas, asegurando la integridad de los datos y el cumplimiento de los contratos REST.

## 1. Requisitos Previos

* **Java JDK 11** o superior.
* **Gradle** (el proyecto incluye un `gradlew` wrapper).
* **IntelliJ IDEA** (recomendado) con el plugin de Karate instalado.

## 2. Configuración Inicial (Pasos Críticos)

Para que el proyecto se ejecute correctamente, se deben seguir estos pasos de configuración:

### A. Configuración de Variables de Entorno en el IDE
El proyecto utiliza una arquitectura desacoplada. Es necesario configurar la URL base antes de ejecutar las pruebas:

1. Ve a **Run > Edit Configurations...** en IntelliJ.
2. Selecciona la configuración de ejecución de tu Runner (`ApiTestRunner`).
3. En el campo **Environment variables**, añade lo siguiente:
   `URL_BASE=https://petstore.swagger.io/v2`
### B. Gestión de Datos (.json)
El archivo de datos debe estar ubicado en la ruta de recursos de test para ser detectado por el motor de Karate:
* **Ruta:** `src/test/resources/data/mascotas.json`
* Este archivo contiene los payloads necesarios para las operaciones POST y PUT.

## 3. Estructura del Proyecto

* `src/test/java/karate-config.js`: Archivo central de configuración de Karate.
* `src/test/java/karate/runner/ApiTestRunner.java`: Clase Runner de JUnit 5 para ejecutar los escenarios.
* `src/test/resources/karate/users/users.feature`: Definición de los escenarios de prueba en lenguaje Gherkin.
* `src/test/resources/data/mascotas.json`: Almacén de datos de prueba en formato JSON.

## 4. Ejecución de las Pruebas

### Desde IntelliJ:
Haz clic derecho en la clase `ApiTestRunner.java` y selecciona **Run 'ApiTestRunner'**.