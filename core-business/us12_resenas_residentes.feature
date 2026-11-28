Feature: Consulta de reseñas verificadas de residentes y entorno (US12)
  Como buscador de vivienda en alquiler (Mateo Vargas)
  Quiero leer calificaciones verificadas de residentes actuales sobre seguridad, ruido, internet y gestión del edificio
  Para evitar alquilar en un inmueble con vicios ocultos

  Background:
    Given que Mateo Vargas consulta la sección "Comunidad y Habitabilidad" de un edificio en PropIQ

  Scenario Outline: Visualización de puntajes promedio por dimensión de habitabilidad
    Given que el edificio "<nombre_edificio>" cuenta con "<total_resenas>" reseñas de residentes verificados
    When Mateo Vargas despliega el panel de reputación vecinal
    Then el sistema muestra los puntajes promedio de seguridad "<seguridad>", nivel de ruido "<ruido>" y conectividad "<internet>" sobre 5.0 estrellas

    Examples:
      | nombre_edificio     | total_resenas | seguridad | ruido | internet |
      | Residencial Salaverry| 14            | 4.6       | 4.2   | 4.8      |
      | Edificio Parque Sur  | 8             | 4.1       | 3.4   | 4.5      |

  Scenario: Edificio nuevo sin reseñas registradas aún
    Given que el edificio "Torre San Felipe" tiene 0 reseñas registradas
    When Mateo Vargas accede a la sección "Comunidad y Habitabilidad"
    Then el sistema muestra el mensaje "Aún no hay reseñas verificadas para este edificio"
    And habilita el botón "Seguir edificio" para recibir notificaciones de nuevas opiniones

    