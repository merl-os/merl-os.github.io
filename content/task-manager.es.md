+++
title = "Administrador de tareas"
description = "El Administrador de tareas de MerlOS: qué gasta cada aplicación, qué se abre al iniciar sesión y qué te está frenando, colocado como en Windows 11."
slug = "task-manager"
weight = 3
[extra]
id = "taskmanager"
repo = "merlon-taskmanager"
headline = "Descubre qué frena tu equipo"
short = "Lo que gasta cada aplicación, de un vistazo. Pulsa Ctrl + Mayús + Esc y ahí está."
more = "Conoce el Administrador de tareas"
lead = "Pulsa Ctrl + Mayús + Esc y tienes la respuesta: qué aplicación está usando el procesador, la memoria, el disco, la red o la tarjeta gráfica, y qué puedes hacer."
shot = "tasks-processes"
frame = "window"
alt = "La página Procesos, con el procesador, la memoria, el disco, la red y la gráfica que usa cada aplicación"
facts = [["7", "páginas, las de Windows 11"], ["28", "columnas para elegir en Detalles"], ["30 días", "de historial de cada aplicación"]]

[[extra.blocks]]
id = "slow"
kind = "flow"
nav = "Paso a paso"
title = "¿Va lento? En cuatro pasos"
items = [
  ["processes", "Miras", "Ordena las aplicaciones por lo que gastan. Las casillas más cargadas tienen un color más fuerte."],
  ["pause", "Lo dejas quieto", "Mantén pulsada la tecla Ctrl y la lista deja de moverse."],
  ["efficiency", "La frenas", "El modo de eficiencia contiene la aplicación sin cerrarla."],
  ["checkmark", "O la cierras", "Entera, con todo lo que había abierto."],
]

[[extra.blocks]]
id = "performance"
kind = "rows"
nav = "Rendimiento"
frame = "window"
title = "El último minuto, dibujado"
items = [
  ["tasks-cpu", "Cada pieza, con su gráfica", "Procesador, memoria, discos y red, con sus datos. También la tarjeta gráfica, por ahora solo si es NVIDIA."],
  ["tasks-memory", "Adónde se va la memoria", "Cuánta está en uso, cuánta es caché y cuánta queda de verdad."],
]

[[extra.blocks]]
id = "startup"
kind = "rows"
nav = "Arranque"
frame = "window"
title = "Empieza antes"
items = [
  ["tasks-startup", "Lo que te cuesta cada aplicación", "Cuánto trabajo le dan al equipo las que se abren solas, y cuánto tardan en estar listas. Desactiva la que sobre."],
  ["tasks-details", "Y si quieres verlo todo", "Cada proceso, uno a uno: su prioridad, sus núcleos, su orden y hasta 28 columnas."],
]

[[extra.blocks]]
id = "pages"
kind = "features"
look = "grid"
nav = "Páginas"
title = "Qué hay en cada página"
items = [
  ["processes", "Procesos", "Las aplicaciones y lo que va por detrás, con lo que gastan."],
  ["performance", "Rendimiento", "Gráficas de un minuto y los datos del hardware."],
  ["history", "Historial", "Tiempo de procesador y uso de la red en los últimos 30 días."],
  ["startup", "Aplicaciones de arranque", "Lo que se abre al iniciar sesión, y su impacto."],
  ["people", "Usuarios", "Lo que usa cada persona con la sesión iniciada."],
  ["details", "Detalles", "Cada proceso, con su prioridad y su afinidad."],
  ["services", "Servicios", "Los del sistema y los tuyos: iniciar, detener y reiniciar."],
]

[[extra.blocks]]
id = "windows"
kind = "table"
nav = "Diferencias"
title = "En qué se diferencia del de Windows"
text = "Se ve igual, pero debajo hay Linux. Preferimos contártelo."
words = true
head = ["Qué", "Aquí"]
[[extra.blocks.tables]]
rows = [
  ["Modo de eficiencia", "Vale para la aplicación entera, y dura hasta que la cierras"],
  ["Tiempo de inicio", "Una columna que Windows no tiene: cuánto tarda cada aplicación en estar lista"],
  ["Historial de red", "Solo se cuenta con el Administrador de tareas abierto"],
  ["Tarjeta gráfica", "Se ve desde el principio; en Windows hay que añadirla"],
  ["Desconectar a un usuario", "Bloquea su sesión, que sigue abierta"],
]

[[extra.blocks]]
id = "limits"
kind = "limits"
nav = "Límites"
title = "Lo que aún no hace"
items = [
  "Las gráficas de la tarjeta gráfica son solo para NVIDIA. Faltan AMD e Intel.",
  "Hay cosas escritas pero sin probar: cerrar la sesión de otro usuario, cambiar servicios del sistema y subir la prioridad de un proceso.",
  "El impacto de las aplicaciones de arranque se ve la siguiente vez que inicias sesión tras instalarlo.",
]

[[extra.blocks]]
id = "install"
kind = "install"
nav = "Pruébalo"
title = "Pruébalo"
text = "MerlOS ya lo incluye. En otra distribución con Plasma 6 necesitas Podman, y se instala solo para tu cuenta:"
code = """
git clone https://github.com/merl-os/merlon-taskmanager.git && cd merlon-taskmanager
scripts/dev.sh image      # una vez: prepara el contenedor
scripts/dev.sh install    # y uninstall, para quitarlo"""
link = "Todos los pasos, en su repositorio"
url = "https://github.com/merl-os/merlon-taskmanager#install"
+++
