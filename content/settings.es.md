+++
title = "Configuración"
description = "Configuración de MerlOS: todos los ajustes de KDE Plasma, ordenados como en Windows 11, con un buscador que entiende los dos nombres."
slug = "settings"
weight = 2
[extra]
id = "settings"
repo = "merlon-control-panel"
headline = "Todo tu equipo, en un solo sitio"
short = "Todos los ajustes de Plasma, ordenados como en Windows 11. Dejas de buscar y encuentras."
more = "Conoce Configuración"
lead = "Plasma deja cambiar casi cualquier cosa, pero reparte sus ajustes entre varios programas. Aquí están juntos, con el orden y los nombres de Windows 11."
shot = "settings-home"
frame = "window"
alt = "La página de inicio de Configuración, con el nombre del equipo, la red y los ajustes más usados"
facts = [["10", "secciones, las de Windows 11"], ["~100", "páginas de ajustes"], ["1", "página para todas las actualizaciones"]]

[[extra.blocks]]
id = "find"
kind = "rows"
nav = "Encontrar"
frame = "window"
title = "Lo primero es encontrarlo"
items = [
  ["settings-search", "Un buscador que te entiende", "Escribe lo que quieres cambiar. Encuentra cada ajuste por su nombre de Windows o por el de Plasma."],
  ["settings-sections", "Cada cosa en su sección", "Una lista corta, y una línea que dice qué hay dentro. Los ajustes del hardware que no tienes no estorban."],
]

[[extra.blocks]]
id = "sections"
kind = "features"
look = "grid"
nav = "Secciones"
title = "Qué hay en cada sección"
items = [
  ["laptop", "Sistema", "Pantalla, sonido, notificaciones, energía, luz nocturna, ventanas y escritorios virtuales."],
  ["bluetooth", "Bluetooth y dispositivos", "Ratón, teclado, panel táctil, impresoras, lápices y mandos."],
  ["wifi_1", "Red e Internet", "Wifi, Ethernet, VPN y proxy."],
  ["paint_brush", "Personalización", "Fondo, colores, temas, barra de tareas, fuentes, iconos y pantalla de bloqueo."],
  ["apps_settings", "Aplicaciones", "Las predeterminadas, las que se abren al iniciar sesión y el gestor de archivos."],
  ["person", "Cuentas", "Usuarios, cuentas en línea y pantalla de inicio de sesión."],
  ["clock", "Hora e idioma", "Reloj, región, idioma y ortografía."],
  ["accessibility", "Accesibilidad", "Ayudas para la vista y el teclado, y el teclado en pantalla."],
  ["shield_lock", "Privacidad y seguridad", "Permisos de las aplicaciones, contraseñas, archivos recientes y búsqueda."],
  ["arrow_sync", "Actualización de software", "El sistema, las aplicaciones y el firmware."],
]

[[extra.blocks]]
id = "change"
kind = "rows"
nav = "Cambiar"
frame = "window"
title = "Y cambiarlo, sin miedo"
items = [
  ["settings-display", "Cuidada también por dentro", "Las mismas tarjetas e interruptores en cada página. Casi todos los cambios se guardan al momento, y los demás lo dicen con un botón Aplicar."],
  ["settings-themes", "Cambia de aspecto de una vez", "Elige un tema y cambian las ventanas, los colores, los iconos y el fondo. Si quieres, el modo oscuro llega solo por la noche."],
  ["settings-taskbar", "La barra de tareas, a tu medida", "Más grande o más compacta, con los iconos juntos o separados. Y junto al reloj, solo lo que te interesa ver: también puedes quitar el portapapeles y la esquina que enseña el escritorio."],
]

[[extra.blocks]]
id = "update"
kind = "flow"
nav = "Actualizar"
title = "Actualizar, en una sola página"
text = "El sistema es una imagen que se cambia entera, y las aplicaciones van aparte. Aquí ves las dos cosas, y qué falta por hacer."
items = [
  ["arrow_sync", "Comprueba", "El sistema, las aplicaciones y el firmware, juntos."],
  ["cube", "Prepara", "El sistema nuevo se descarga sin tocar el que estás usando."],
  ["flash", "Reinicias", "Cuando te venga bien. Es entonces cuando cambias al nuevo."],
  ["history", "Vuelves atrás", "Si algo sale mal, la versión anterior sigue en el disco."],
]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Límites"
title = "Lo que aún no hace"
items = [
  "La página de los fondos conserva la cuadrícula oscura de Plasma, también con el tema claro.",
  "El firmware se ofrece aquí, pero se instala desde Discover.",
  "Los módulos que son solo para móviles o para X11 se quedan fuera.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Pruébala"
title = "Pruébala"
text = "MerlOS ya la incluye. En otra distribución con Plasma 6 necesitas Podman, y se instala solo para tu cuenta:"
code = """
git clone https://github.com/merl-os/merlon-control-panel.git && cd merlon-control-panel
scripts/dev.sh image      # una vez: prepara el contenedor
scripts/dev.sh install    # y uninstall, para quitarla"""
link = "Todos los pasos, en su repositorio"
url = "https://github.com/merl-os/merlon-control-panel#install"
+++
