Feature: Diseño responsivo multiplataforma y accesibilidad visual (US40)
  Como usuario que consulta PropIQ desde smartphone o computadora
  Quiero que todas las pantallas se adapten correctamente a la resolución del dispositivo
  Para operar sin desbordes horizontales ni pérdida de legibilidad

  Scenario Outline: Adaptación correcta de componentes clave en distintos viewports
    Given que el usuario accede a PropIQ desde un dispositivo "<dispositivo>" con resolución "<resolucion>"
    When navega por el buscador, la ficha del inmueble y el panel de contratos
    Then el desplazamiento horizontal es igual a "0" píxeles
    And todos los controles interactivos mantienen un área táctil mínima de "44x44" píxeles

    Examples:
      | dispositivo | resolucion |
      | Smartphone  | 360x800    |
      | Tablet      | 768x1024   |
      | Desktop     | 1920x1080  |