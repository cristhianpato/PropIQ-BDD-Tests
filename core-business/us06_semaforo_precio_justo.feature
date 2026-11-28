Feature: Indicador semáforo de precio justo por metro cuadrado (US06)
  Como buscador de vivienda en alquiler (Mateo Vargas)
  Quiero visualizar un indicador visual que compare el precio/m2 del inmueble frente al promedio del distrito
  Para identificar rápidamente si la tarifa publicada es justa o presenta sobreprecio

  Background:
    Given que PropIQ cuenta con el índice histórico actualizado de precios por m2 en Lima Metropolitana
    And Mateo Vargas accede a la ficha detallada de un departamento en alquiler

  Scenario Outline: Clasificación automática del semáforo de valorización zonal
    Given que el inmueble ubicado en "<distrito>" tiene un área de "<area_m2>" m2 y alquiler total de "<alquiler_total>" soles
    And el promedio histórico de la zona es de "<promedio_zonal_m2>" soles/m2
    When el sistema calcula la desviación porcentual del precio por m2
    Then muestra el indicador semáforo en color "<color_semaforo>" con la etiqueta "<etiqueta_estado>"

    Examples:
      | distrito    | area_m2 | alquiler_total | promedio_zonal_m2 | color_semaforo | etiqueta_estado        |
      | Jesús María | 65      | 1950           | 33.0              | Verde          | Precio Justo (-9.1%)   |
      | Pueblo Libre| 50      | 1750           | 33.5              | Ámbar          | En rango zonal (+4.5%) |
      | Lince       | 45      | 2100           | 35.0              | Rojo           | Sobreprecio (+33.3%)   |

  Scenario: Inmueble en microzona sin muestra estadística suficiente
    Given que el inmueble se ubica en una urbanización con menos de 5 registros históricos comparables
    When Mateo Vargas abre la ficha del inmueble
    Then el sistema muestra el indicador en estado "Neutro" con el aviso "Referencia zonal en recopilación"