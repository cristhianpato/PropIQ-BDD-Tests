Feature: Publicación de inmueble con validación de titularidad (US29)
  Como propietario independiente (Carlos Rivera)
  Quiero registrar mi departamento adjuntando mi documento de identidad y partida registral
  Para obtener el sello "Propietario Verificado" y generar confianza sin recurrir a intermediarios

  Background:
    Given que Carlos Rivera ha iniciado sesión en PropIQ con rol "Propietario"
    And accede al módulo "Mis Propiedades > Nueva Propiedad"

  Scenario Outline: Registro exitoso y asignación de sello Propietario Verificado
    When completa los datos del inmueble en "<distrito>", alquiler base "<alquiler>", mantenimiento "<mantenimiento>"
    And adjunta el documento "<tipo_documento>" con número "<numero_doc>" en formato PDF legible
    Then el sistema valida la titularidad del propietario
    And publica el anuncio con la insignia "Propietario Verificado" en estado "<estado_publicacion>"

    Examples:
      | distrito    | alquiler | mantenimiento | tipo_documento   | numero_doc   | estado_publicacion |
      | Jesús María | 2000     | 250           | Partida SUNARP   | P03145892    | Activo             |
      | San Miguel  | 1650     | 180           | Título Propiedad | TP-2021-8841 | Activo             |

  Scenario: Rechazo de verificación por documento ilegible o titular no coincidente
    When adjunta un archivo de partida registral borroso o cuyo titular no coincide con su DNI registrado
    Then el sistema mantiene el anuncio en estado "Pendiente de Validación"
    And notifica el motivo específico para subsanar el documento antes de publicar

    