Feature: Disponibilidad operativa y respaldos automáticos en la nube (USNF03)
  Como propietario que gestiona contratos e historial de cuotas
  Quiero que la plataforma garantice una disponibilidad mínima del 99.9% y backups diarios
  Para evitar la pérdida de registros contractuales

  Scenario Outline: Continuidad operativa y recuperación ante fallos
    Given que PropIQ opera en entorno productivo en la nube
    When se evalúa la métrica "<metrica_sla>" bajo condiciones de "<escenario>"
    Then el sistema cumple el umbral mínimo de "<umbral_esperado>" sin pérdida de datos confirmados

    Examples:
      | metrica_sla        | escenario                  | umbral_esperado |
      | Uptime mensual     | Operación continua 30d     | 99.9%           |
      | RPO (Punto recup.) | Restauración backup diario | <= 24 horas     |