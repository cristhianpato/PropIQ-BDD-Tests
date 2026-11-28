Feature: Registro de contrato digital sin cruce de fechas (US22)
  Como propietario independiente (Carlos Rivera)
  Quiero registrar los contratos de arrendamiento de mis propiedades con fechas de inicio, fin y garantía
  Para centralizar mis acuerdos y evitar duplicidad de reservas sobre un mismo inmueble

  Background:
    Given que Carlos Rivera posee el inmueble verificado "PROP-JM-104" en su panel administrativo
    And accede a la sección "Gestión de Contratos"

  Scenario Outline: Creación válida de contrato de arrendamiento activo
    When registra un contrato para el inquilino "<inquilino>" desde "<fecha_inicio>" hasta "<fecha_fin>"
    And define una renta mensual de "<renta>" soles con garantía de "<meses_garantia>" mes(es)
    Then el sistema guarda el contrato en estado "Vigente"
    And cambia automáticamente la disponibilidad del inmueble a "Alquilado" en el portal público

    Examples:
      | inquilino     | fecha_inicio | fecha_fin  | renta | meses_garantia |
      | Mateo Vargas  | 2026-12-01   | 2027-11-30 | 2000  | 1              |
      | Valeria Gómez | 2026-12-15   | 2027-06-14 | 1750  | 2              |

  Scenario: Bloqueo por solapamiento de fechas en inmueble ocupado
    Given que el inmueble "PROP-JM-104" tiene un contrato vigente del "2026-12-01" al "2027-11-30"
    When Carlos Rivera intenta registrar otro contrato con fecha de inicio "2027-03-01"
    Then el sistema bloquea el registro y muestra la alerta "Conflicto de vigencia: el inmueble ya cuenta con un contrato 
    activo en ese rango"