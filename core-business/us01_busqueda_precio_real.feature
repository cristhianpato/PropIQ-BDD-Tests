Feature: Búsqueda de alquileres con costo mensual total desglosado (US01)
  Como buscador de vivienda en alquiler (Mateo Vargas)
  Quiero filtrar departamentos por distrito y presupuesto total mensual (alquiler + mantenimiento + cochera)
  Para evitar costos ocultos antes de agendar una visita

  Background:
    Given que Mateo Vargas ha iniciado sesión en PropIQ con rol "Arrendatario"
    And existen inmuebles verificados publicados en el catálogo de alquileres

  Scenario Outline: Filtrado de inmuebles por distrito y costo mensual total real
    When ingresa el distrito "<distrito>" y un presupuesto máximo total de "<presupuesto_max>" soles
    And selecciona el filtro de tipo de inmueble "<tipo_inmueble>"
    Then el sistema muestra "<cantidad_resultados>" propiedades que cumplen con el presupuesto total
    And cada tarjeta desglosa el alquiler base "<alquiler_base>", mantenimiento "<mantenimiento>" y costo total "<costo_total>"

    Examples:
      | distrito    | presupuesto_max | tipo_inmueble | cantidad_resultados | alquiler_base | mantenimiento | costo_total |
      | Jesús María | 2200            | Departamento  | 4                   | 1850          | 250           | 2100        |
      | Pueblo Libre| 1800            | Minidepa      | 3                   | 1550          | 180           | 1730        |
      | Lince       | 2500            | Departamento  | 5                   | 2100          | 300           | 2400        |

  Scenario: Búsqueda sin propiedades dentro del presupuesto ingresado
    When ingresa el distrito "Miraflores" y un presupuesto máximo total de "900" soles
    Then el sistema muestra el mensaje "No se encontraron alquileres verificados dentro de ese presupuesto total"
    And sugiere distritos colindantes con tarifas promedio acordes al monto ingresado