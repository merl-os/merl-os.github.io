+++
title = "Tienda"
description = "La Tienda de MerlOS: las aplicaciones de Flathub y FlatPark y los paquetes del sistema, con lo que cada una puede tocar en tu equipo."
slug = "store"
weight = 3
[extra]
id = "store"
repo = "merlon-store"
headline = "Encuéntrala, mira qué hace, instálala"
short = "Miles de aplicaciones para Linux en un solo sitio. Antes de instalar una ves a qué puede llegar en tu equipo, y después lo puedes cambiar."
more = "Conoce la Tienda"
lead = "Tiene el aspecto de Microsoft Store y las aplicaciones de Linux: las de Flathub y FlatPark y, aparte, los paquetes del sistema. Y no hay que crear ninguna cuenta."
shot = "store-home"
frame = "window"
alt = "La página de inicio de la Tienda, con una aplicación recomendada y las más populares"
facts = [["2", "fuentes de aplicaciones, juntas"], ["0", "cuentas que crear"], ["1", "aviso al día, si hay algo nuevo"]]

[[extra.blocks]]
id = "find"
kind = "rows"
nav = "Elegir"
frame = "window"
title = "Sabes lo que instalas"
items = [
  ["store-app", "La ficha entera, antes de decidir", "Imágenes, qué hace, su valoración, las novedades y cuánto hay que descargar. Y de dónde sale: «Verificada» solo aparece si Flathub ha comprobado quién está detrás."],
]

[[extra.blocks]]
id = "permissions"
kind = "rows"
nav = "Permisos"
frame = "window"
title = "Tú decides qué puede tocar"
items = [
  ["store-permissions", "Permisos que se entienden", "La red, tus archivos, el sonido, los dispositivos. Cada uno con su interruptor, y todo lo demás en «Avanzado». Lo que cambias queda marcado, y puedes dejarlo como venía."],
]

[[extra.blocks]]
id = "ways"
kind = "features"
look = "cards"
nav = "De dónde salen"
title = "Tres sitios, cada uno a su manera"
text = "Lo que está en varias fuentes sale una sola vez, y su ficha te deja elegir."
items = [
  ["globe_search", "Flathub", "El gran catálogo de aplicaciones para Linux. Cada una va en su propio espacio aislado, aparte del sistema."],
  ["puzzle_piece", "FlatPark", "Aplicaciones que allí faltan, descargadas de quien las hace. Flathub no las ha revisado, y la Tienda dice de dónde vienen."],
  ["cube", "Paquetes del sistema", "Para lo que tiene que ir dentro del sistema. Eliges varios, se aplican juntos y se usan después de reiniciar."],
]

[[extra.blocks]]
id = "more"
kind = "features"
look = "grid"
nav = "Y más"
title = "Hecha para usarla sin pensar"
items = [
  ["history", "Tu biblioteca", "Lo instalado, lo que se está descargando y lo que tiene una versión nueva. Un aviso lo dice una vez al día, también con la Tienda cerrada."],
  ["search", "Busca mientras escribes", "Por el nombre o por lo que hace, y las tildes dan igual."],
  ["person", "Solo para tu cuenta", "Instalar no pide la contraseña, y no toca las aplicaciones de nadie más."],
  ["arrow_download", "Acaba lo que empieza", "Si cierras la ventana en mitad de una descarga, la descarga termina igual."],
  ["shield_lock", "Lo que haces se queda aquí", "Pide listas enteras. Lo que buscas y lo que instalas no se envía."],
  ["link", "También desde la web", "Los botones «Instalar» de flathub.org la abren."],
]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Límites"
title = "Lo que aún no hace"
items = [
  "Cambiar los paquetes del sistema solo está probado con un programa de mentira, no con un cambio real.",
  "Instalar para todas las cuentas del equipo está sin probar.",
  "Puedes leer las valoraciones, pero no escribir reseñas.",
  "El firmware se sigue instalando desde Discover.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Pruébala"
title = "Pruébala"
text = "Llegará con la próxima imagen de MerlOS. En otra distribución con Plasma 6 necesitas Podman, y se instala solo para tu cuenta:"
code = """
git clone https://github.com/merl-os/merlon-store.git && cd merlon-store
scripts/dev.sh image      # una vez: prepara el contenedor
scripts/dev.sh install    # y uninstall, para quitarla"""
link = "Todos los pasos, en su repositorio"
url = "https://github.com/merl-os/merlon-store#install"
+++
