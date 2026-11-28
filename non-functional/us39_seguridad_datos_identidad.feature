Feature: Protección y cifrado de credenciales y documentos de verificación (US39)
  Como usuario o propietario de PropIQ
  Quiero que mis datos personales (DNI/Partida SUNARP) y contratos viajen cifrados y protegidos por rol
  Para garantizar la confidencialidad e integridad de mi información

  Scenario Outline: Control de acceso RBAC y cifrado en endpoints sensibles
    Given que un usuario con rol "<rol>" intenta acceder al recurso "<recurso>"
    When realiza la petición HTTP sobre protocolo "<protocolo>"
    Then el sistema responde con estado "<codigo_http>"
    And exige cifrado TLS 1.3 con credenciales almacenadas mediante hash Argon2

    Examples:
      | rol          | recurso                       | protocolo | codigo_http |
      | Propietario  | /api/v1/contratos/propietario | HTTPS     | 200         |
      | Arrendatario | /api/v1/contratos/propietario | HTTPS     | 403         |
      | Anónimo      | /api/v1/perfil/verificacion   | HTTPS     | 401         |