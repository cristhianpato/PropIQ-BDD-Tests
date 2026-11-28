Feature: Tiempo de respuesta en búsqueda y cálculo de indicadores (US38)
  Como usuario de PropIQ
  Quiero que las búsquedas filtradas y el semáforo de precios respondan en menos de 2 segundos
  Para navegar de forma ágil sin demoras

  Scenario Outline: Cumplimiento de latencia máxima p95 bajo concurrencia
    Given que la base de datos contiene "<total_inmuebles>" inmuebles indexados
    And existen "<usuarios_concurrentes>" usuarios realizando consultas simultáneas
    When se ejecuta la operación "<operacion>"
    Then el tiempo de respuesta del servidor p95 es menor o igual a "<tiempo_max_seg>" segundos

    Examples:
      | total_inmuebles | usuarios_concurrentes | operacion                       | tiempo_max_seg |
      | 5000            | 200                   | Búsqueda multicriterio alquiler | 2.0            |
      | 5000            | 200                   | Cálculo semáforo $/m2 zonal     | 2.0            |