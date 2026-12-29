+++
title = "El escritorio"
description = "Merlon, el escritorio de MerlOS: el aspecto de Windows 11 sobre KDE Plasma, con su barra de tareas, su menú Inicio, los iconos ordenados junto al reloj y carpetas para compartir."
slug = "desktop"
weight = 1
[extra]
id = "desktop"
repo = "merlon-theme"
headline = "Ya sabes usarlo"
lead = "Merlon le da a KDE Plasma el aspecto y el orden de Windows 11: la barra de tareas, el menú Inicio, las ventanas y hasta los iconos junto al reloj. Debajo sigue estando Plasma entero."
shot = "desktop"
frame = "screen"
alt = "El escritorio Merlon con Configuración, la Tienda y la Terminal abiertas"

[[extra.blocks]]
id = "taskbar"
kind = "gallery"
nav = "Barra de tareas"
title = "La barra de tareas, pieza a pieza"
text = "Inicio y tus aplicaciones en el centro; el estado del equipo a la derecha. Todo se abre encima de su botón."
items = [
  ["desktop-search", "Inicio", "Tus aplicaciones ancladas y, en cuanto escribes, aplicaciones, ajustes y documentos."],
  ["desktop-quick", "Ajustes rápidos", "Red, Bluetooth, ahorro de energía, luz nocturna, modo oscuro y volumen. La flecha enseña entre qué elegir sin salir del panel."],
  ["desktop-taskbar", "Lo que tienes abierto", "Cada ventana, en miniatura sobre su botón. Una línea debajo dice cuáles están abiertas y cuál estás usando."],
  ["desktop-notifications", "Avisos y calendario", "Lo que te has perdido y el mes, juntos, a un clic del reloj."],
  ["desktop-clipboard", "Lo que has copiado", "El texto, las imágenes y los archivos del portapapeles, para usarlos otra vez o borrarlos. Las contraseñas solo se nombran, nunca se enseñan."],
]

[[extra.blocks]]
id = "tray"
kind = "rows"
nav = "Iconos junto al reloj"
frame = "screen"
title = "Por fin, iconos ordenados junto al reloj"
text = "En Linux cada aplicación dibuja su icono a su manera: unos enormes, otros diminutos y otros que no se ven en una barra clara. Hemos rehecho esa zona."
items = [
  ["desktop-tray", "Detrás de la flecha, y con su nombre", "A la vista solo queda lo que tú eliges, y lo que necesite tu atención. Lo demás espera detrás de la flecha, y ya no hay que adivinar qué es cada icono."],
]

[[extra.blocks]]
id = "icons"
kind = "flow"
text = "Esto le pasa a cada icono antes de que lo veas:"
items = [
  ["window", "La aplicación lo entrega", "Del tamaño y del color que le parece."],
  ["search_settings", "Lo buscamos", "Si el que pide no existe, usamos el de la aplicación."],
  ["top_speed", "Lo medimos", "Los macizos encogen y los diminutos crecen, hasta que todos pesan lo mismo."],
  ["color", "Lo teñimos", "Si es de un solo color, toma el de la barra, clara u oscura."],
  ["taskbar", "Le damos su sitio", "A la vista, o detrás de la flecha con su nombre."],
]

[[extra.blocks]]
id = "files"
kind = "rows"
nav = "Archivos"
frame = "window"
title = "Tus archivos, como en el Explorador"
items = [
  ["files", "Dolphin, con sus mejores galas", "El gestor de archivos de KDE, con una barra para las acciones de siempre, los nombres y los detalles en columnas, y tus sitios a la izquierda."],
  ["files-share", "Comparte una carpeta sin configurar nada", "Botón derecho, eliges el nombre que verán los demás y quién puede abrirla: una persona, un grupo o todos los que tienen cuenta. Entran con la contraseña de su cuenta en este equipo."],
]

[[extra.blocks]]
id = "share"
kind = "features"
look = "cards"
items = [
  ["router", "Solo en casa", "La puerta se abre únicamente en las redes que permites. En una cafetería, nadie ve tus carpetas."],
  ["shield_lock", "Solo esa carpeta", "Las carpetas ocultas, las del sistema y tu carpeta personal entera no se pueden compartir, ni por error."],
  ["code", "También con sharectl", "Lo mismo desde la terminal: quién puede entrar, quién está dentro ahora y qué redes están permitidas."],
]

[[extra.blocks]]
id = "theme"
kind = "themes"
nav = "Tema"
title = "Un tema, en claro y en oscuro"
text = "Lo cambias todo de una vez y, si quieres, el oscuro llega solo por la noche."
shot = "desktop-windows"
names = ["Merlon claro", "Merlon oscuro"]

[[extra.blocks]]
id = "wallpapers"
kind = "wallpapers"
nav = "Fondos"
title = "Fondos propios"
text = "Trece diseños hechos en 3D para MerlOS, cada uno con su versión clara y su versión oscura. Cintas es el que ves desde el primer arranque, y cinco tienen también el logo tejido en el dibujo, como ADN con la M."
items = ["ribbons", "cascade", "aurora", "dna", "dna-logo", "silk", "layers", "facets", "mosaic", "arches", "battlements", "blocks", "plumage", "emblem"]
names = ["Cintas", "Cascada", "Aurora", "ADN", "ADN con la M", "Seda", "Capas", "Facetas", "Mosaico", "Arcos", "Almenas", "Bloques", "Plumaje", "Emblema"]

[[extra.blocks]]
id = "parts"
kind = "features"
look = "grid"
title = "Hasta el último botón"
text = "Un tema suele cambiar los colores. Este cambia cada pieza que tocas."
items = [
  ["options", "Controles", "Botones, campos, interruptores, menús, pestañas y listas, iguales en las aplicaciones de KDE y Qt."],
  ["window_header_horizontal", "Ventanas", "Las esquinas redondeadas, su sombra y los tres botones donde los buscas."],
  ["sparkle", "Iconos", "Los Fluent de Microsoft, que son libres, y carpetas propias, cada una con su color."],
  ["text_font", "Letra", "Selawik, la hermana libre de la de Windows, suavizada para leerse bien en cualquier pantalla."],
  ["weather_moon", "Noche", "El fondo, las ventanas y las aplicaciones se oscurecen a la vez, y la luz nocturna suaviza la pantalla."],
  ["person_key", "Ctrl + Alt + Supr", "Reposo, reiniciar, apagar, cerrar sesión… y el Administrador de tareas, como lo recuerdas."],
]

[[extra.blocks]]
id = "size"
kind = "table"
nav = "A tu gusto"
title = "Y si lo quieres de otra manera"
text = "En Configuración → Personalización → Barra de tareas, y lo ves cambiar al momento."
words = true
head = ["Qué", "Entre qué eliges"]
notes = ["Siguen estando todas las opciones de Plasma: varias barras, elementos gráficos, escritorios virtuales, otros temas."]
[[extra.blocks.tables]]
rows = [
  ["Tamaño de la barra", "Pequeña, mediana o grande, con sus iconos a juego"],
  ["Separación entre iconos", "Juntos, normal o separados"],
  ["Iconos junto al reloj", "Tres tamaños"],
  ["Cuáles están a la vista", "Uno a uno, o siempre todos"],
  ["Portapapeles", "Con su icono en la barra, o sin él"],
  ["Mostrar escritorio", "La línea fina de la esquina, o nada"],
]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Límites"
title = "Lo que aún no hace"
items = [
  "Las aplicaciones de GTK conservan su propio aspecto.",
  "Las carpetas compartidas aún no se han probado desde un Windows de verdad.",
  "A quien le das acceso a una carpeta tiene que iniciar sesión una vez en este equipo antes de abrirla desde otro.",
  "Las que se dibujan a sí mismas, y algunas de Flatpak, tampoco cambian.",
  "Está hecho para Plasma 6.8: con cada versión nueva de Plasma hay que revisarlo.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Pruébalo"
title = "Pruébalo"
text = "MerlOS lo trae desde el primer arranque. Las carpetas compartidas, el icono del portapapeles y los fondos nuevos llegarán con la próxima imagen. En otra distribución con Plasma 6.8 hacen falta el paquete de escritorio de Configuración y el tema:"
code = """
git clone https://github.com/merl-os/merlon-theme.git && cd merlon-theme
scripts/dev.sh image      # una vez: prepara el contenedor
scripts/dev.sh install    # solo para tu cuenta
scripts/dev.sh apply light"""
link = "Todos los pasos, en su repositorio"
url = "https://github.com/merl-os/merlon-theme#install-it-in-your-account"
+++
