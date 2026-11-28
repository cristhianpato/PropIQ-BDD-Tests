Feature: Seguimiento de cuotas mensuales y alertas de vencimiento (US25 Y US33)
  Como propietario independiente (Carlos Rivera)
  Quiero visualizar el estado de las cuotas mensuales de cada inquilino y recibir alertas de vencimiento
  Para reducir la morosidad y eliminar el control manual en hojas de cálculo

  Background:
    Given que Carlos Rivera tiene contratos vigentes registrados en su dashboard de PropIQ

  Scenario Outline: Actualización del estado de cuota mensual según fecha de corte
    Given que la cuota del mes "<mes>" por "<monto>" soles vence el día "<dia_vencimiento>"
    When el sistema evalúa el estado de pago en la fecha "<fecha_evaluacion>" con pago registrado "<pago_registrado>"
    Then la cuota se muestra con el estado "<estado_cuota>" y saldo pendiente "<saldo_pendiente>" soles

    Examples:
      | mes       | monto | dia_vencimiento | fecha_evaluacion | pago_registrado | estado_cuota | saldo_pendiente |
      | Diciembre | 2000  | 05              | 2026-12-04       | Sí              | Pagado       | 0               |
      | Enero     | 2000  | 05              | 2027-01-03       | No              | Pendiente    | 2000            |
      | Febrero   | 2000  | 05              | 2027-02-08       | No              | Vencido      | 2000            |

  Scenario: Envío automático de recordatorio preventivo de pago
    Given que faltan 3 días para el vencimiento de una cuota en estado "Pendiente"
    When se ejecuta el servicio diario de notificaciones de PropIQ
    Then el sistema envía un recordatorio automático al arrendatario y actualiza el log de notificaciones en el panel del 
    propietario