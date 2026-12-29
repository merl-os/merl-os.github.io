+++
title = "Terminal"
description = "La Terminal de MerlOS: el motor de Konsole con las pestañas en la barra de título, paneles y colores que siguen a tu tema."
slug = "terminal"
weight = 6
[extra]
id = "terminal"
repo = "merlon-terminal"
headline = "Las órdenes de siempre, mejor colocadas"
short = "Las pestañas en la barra de título, la pantalla dividida en los paneles que quieras y unos colores que siguen a tu tema. Debajo está Konsole."
more = "Conoce la Terminal"
lead = "No hemos hecho otra terminal: esta usa el motor de Konsole, que lleva décadas demostrando que funciona, y le pone alrededor la ventana que conoces de Windows 11."
shot = "terminal-tabs"
frame = "window"
alt = "La Terminal con tres pestañas en su barra de título"

[[extra.blocks]]
id = "panes"
kind = "rows"
nav = "Paneles"
frame = "window"
title = "Varias cosas a la vista"
items = [
  ["terminal-panes", "Divídela las veces que quieras", "Hacia la derecha o hacia abajo, dentro de la misma pestaña. Pasas de un panel a otro con Alt y una flecha."],
]

[[extra.blocks]]
id = "parts"
kind = "features"
look = "grid"
nav = "Qué tiene"
title = "Lo que notas al usarla"
items = [
  ["tab_desktop", "Pestañas que ordenas", "Arrástralas, duplícalas desde su menú o ciérralas con el botón central. Una nueva se abre en la carpeta donde estabas."],
  ["weather_moon", "Cambia con el tema", "Clara u oscura, también con la ventana ya abierta."],
  ["alert", "Pregunta antes de cerrar", "Si queda un programa en marcha, te dice cuál."],
  ["window_console", "Los ajustes de Konsole", "Tus perfiles, tu letra y tus colores sirven aquí tal cual."],
  ["window_header_horizontal", "Una barra menos", "Las pestañas y los botones de la ventana comparten línea, y el resto es para lo que escribes."],
  ["code", "También desde otros programas", "Se abre en una carpeta, con un perfil o ejecutando una orden."],
]

[[extra.blocks]]
id = "keys"
kind = "keys"
nav = "Teclas"
title = "Sin levantar las manos del teclado"

[[extra.blocks.groups]]
name = "Pestañas y ventanas"
items = [
  ["Ctrl+Mayús+T", "Pestaña nueva"],
  ["Ctrl+Mayús+N", "Ventana nueva"],
  ["Ctrl+Mayús+W", "Cerrar el panel o la pestaña"],
  ["Ctrl+Tab", "Pestaña siguiente"],
  ["Ctrl+Alt+1…9", "Ir a una pestaña; 9 es la última"],
]
[[extra.blocks.groups]]
name = "Paneles y texto"
items = [
  ["Alt+Mayús+＋", "Dividir a la derecha"],
  ["Alt+Mayús+−", "Dividir hacia abajo"],
  ["Alt+← ↑ ↓ →", "Ir a otro panel"],
  ["Ctrl+Mayús+C", "Copiar; con V, pegar"],
  ["Ctrl+Mayús+F", "Buscar"],
  ["F11", "Pantalla completa"],
]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Límites"
title = "Lo que aún no hace"
items = [
  "Una pestaña no se puede sacar a otra ventana.",
  "No tiene paleta de órdenes, y sus teclas no se pueden cambiar.",
  "Sus ajustes son los de Konsole, en su propia ventana.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Pruébala"
title = "Pruébala"
text = "Llegará con la próxima imagen de MerlOS. En otra distribución con Plasma 6 necesitas Podman y Konsole, y se instala solo para tu cuenta:"
code = """
git clone https://github.com/merl-os/merlon-terminal.git && cd merlon-terminal
scripts/dev.sh image      # una vez: prepara el contenedor
scripts/dev.sh install    # y uninstall, para quitarla"""
link = "Todos los pasos, en su repositorio"
url = "https://github.com/merl-os/merlon-terminal#install"
+++
