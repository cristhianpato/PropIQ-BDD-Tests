Feature: Consulta de historial de variaciones de precio del inmueble (US05)
  Como buscador de vivienda en alquiler (Mateo Vargas)
  Quiero revisar el historial de precios anteriores del departamento
  Para verificar si el propietario incrementó artificialmente el monto antes de publicarlo

  Background:
    Given que Mateo Vargas visualiza la ficha de un inmueble verificado en PropIQ

  Scenario Outline: Visualización de línea de tiempo con variaciones históricas de alquiler
    Given que el inmueble con código "<codigo_inmueble>" registra "<num_cambios>" publicaciones previas en los últimos 12 meses
    When Mateo Vargas selecciona la pestaña "Historial de Precios"
    Then el sistema renderiza el gráfico cronológico mostrando el precio inicial "<precio_inicial>" y el precio actual "<precio_actual>"
    And calcula la variación acumulada de "<variacion_pct>"

    Examples:
      | codigo_inmueble | num_cambios | precio_inicial | precio_actual | variacion_pct |
      | PROP-JM-104     | 3           | 1900           | 2050          | +7.9%         |
      | PROP-PL-218     | 2           | 1800           | 1700          | -5.6%         |

  Scenario: Inmueble registrado por primera vez en la plataforma
    Given que el inmueble "PROP-LN-309" no posee publicaciones previas en PropIQ
    When Mateo Vargas selecciona la pestaña "Historial de Precios"
    Then el sistema muestra la etiqueta "Primera publicación verificada" con la fecha de alta del inmueble