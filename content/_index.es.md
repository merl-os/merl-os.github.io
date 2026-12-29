+++
title = "MerlOS"
sort_by = "weight"
[extra]
description = "Una distribución de Linux segura, inmutable y fácil de reconocer, hecha con mucha IA y a la vista de todos."
locale = "es_ES"
other_lang = "English"
other_path = "/"
nav = [["#vision", "La idea"], ["#map", "Cómo encaja"], ["#protection", "Seguridad"], ["#start", "Primer arranque"], ["#updates", "Actualizaciones"], ["#status", "Estado"]]

menu = "Explorar"
menu_home = "La distribución, en conjunto"
index = "En esta página"
install = "Pruébalo"
others_title = "El resto de MerlOS"
others_home = "La distribución"

headline = "Así debería ser el escritorio Linux"
lead = "Seguro por dentro y conocido por fuera. MerlOS es un sistema inmutable, con el aspecto de Windows 11 y tus aplicaciones bajo llave. Software libre y vibe coded."
cta = "Verlo en GitHub"
cta2 = "Qué falta todavía"
warning = "Está en una fase temprana: aún no tiene instalador y no está listo para un equipo del que dependas."
hero_alt = "El escritorio de MerlOS con Configuración, la Tienda y la Terminal abiertas"

vision_title = "Una idea clara de cómo tendría que ser"
vision_text = "Linux tiene las mejores piezas de seguridad que existen, pero casi siempre sueltas y para quien sabe montarlas. MerlOS las junta en un escritorio que cualquiera reconoce."
vision_points = [
  ["shield_lock", "Seguro", "Varias capas de protección, y una sola aplicación que te dice cuáles están activas y qué falta."],
  ["taskbar", "Conocido", "Inicio, la barra de tareas y Configuración están donde los has visto siempre."],
  ["cube", "Difícil de romper", "El sistema no se modifica: se cambia entero. Si una actualización sale mal, vuelves a la anterior."],
]

map_title = "Cómo encaja todo"
map_text = "MerlOS es un conjunto de capas, y cada una se apoya en la de debajo. Arriba está lo que hacemos nosotros; debajo, lo que lleva décadas demostrando que funciona."
map = [
  ["Merlon, el escritorio", "El tema, la barra de tareas, el menú Inicio y los iconos junto al reloj"],
  ["KDE Plasma", "Las ventanas, los ajustes y casi todas las aplicaciones de cada día"],
  ["Fedora Kinoite", "El sistema en una sola imagen: firmada, de solo lectura y que se cambia entera"],
  ["Linux y GNU", "El núcleo que habla con el equipo, y sus herramientas"],
]
map_security = "Vigila todas las capas, de las aplicaciones al núcleo, y te dice en un solo sitio si todo está bien."
map_ours = "Lo que hacemos nosotros"
map_theirs = "Aquello en lo que nos apoyamos"

protection_link = "Cómo lo hace Seguridad"
protection_title = "La seguridad, por capas"
protection_text = "Si una falla, queda la siguiente. Unas vienen puestas, y el asistente del primer arranque prepara las demás, con un interruptor para cada una."
protection_groups = [
  { name = "Desde el primer arranque", layers = [
    ["cube", "Sistema inmutable", "Los archivos del sistema son de solo lectura mientras lo usas."],
    ["checkmark", "Imágenes firmadas", "Tu equipo solo acepta actualizaciones con la firma de MerlOS."],
    ["window_shield", "Cortafuegos y SELinux", "Lo que llega de fuera se filtra, y cada servicio se queda en su sitio."],
    ["laptop", "Núcleo reforzado", "Cierra puertas que un escritorio no necesita y que los ataques suelen usar."],
    ["pulse", "EDR siempre atento", "Vigila en vivo el robo de contraseñas, los programas ocultos y los que se cuelan en el inicio."],
  ] },
  { name = "Las que eliges tú", layers = [
    ["globe_shield", "DNS cifrado y con filtros", "Los anuncios, los rastreadores y los sitios peligrosos se bloquean antes de cargarse."],
    ["options", "Cortafuegos de salida", "Pregunta antes de que una aplicación se conecte a algo nuevo. Tú decides, y se acuerda."],
    ["search_settings", "auditd y Tetragon", "El EDR baja hasta el núcleo: auditd deja constancia y Tetragon, con eBPF, puede cortar el ataque."],
    ["person_key", "VPN", "Todo el equipo por un túnel cifrado, con excepciones para las aplicaciones que elijas."],
    ["lock_closed", "Bóvedas cifradas", "Los datos de cada aplicación, cifrados en su propia bóveda. Se cierra sola cuando dejas de usarla."],
  ] },
]
protection_note = "El asistente propone las tres primeras. La VPN está apagada hasta que la pides, y las bóvedas se crean en Seguridad. Lo que dejes fuera se puede activar después, y nadie te insiste."

start_title = "Listo en unas pocas preguntas"
start_text = "La primera vez que arranca, un asistente te pregunta lo necesario y deja el equipo a tu gusto. Nada cambia hasta el último botón, salvo la red."
start_shots = [
  ["setup-language", "Idioma, teclado y red", "Y el nombre del equipo, para que lo reconozcas en la red."],
  ["setup-avatar", "Tu cuenta y tu imagen", "Dieciséis personajes en 3D, hechos para MerlOS. Después, en Configuración, puedes poner una foto tuya."],
  ["setup-look", "Como a ti te gusta", "Claro u oscuro, el color de énfasis, el fondo y el tamaño de todo."],
  ["setup-protection", "Protegido desde el primer día", "Un interruptor para cada protección, que explica qué hace con palabras normales."],
]
start_note = "Si el asistente falla, se abre el de KDE Plasma, así que nadie se queda sin cuenta."

ai_title = "Vibe coded, y a mucha honra"
ai_text = "Usamos la IA a fondo: escribe la mayor parte de nuestro código. La idea, el criterio y las decisiones son nuestros. Es lo que permite a un proyecto pequeño aspirar a un escritorio entero."
ai_points = [
  ["shield_checkmark", "Se prueba antes de publicarse", "Cada imagen se instala, se arranca y se usa en una máquina virtual. Si algo falla, no sale."],
  ["code", "Todo a la vista", "El código, las pruebas y los cambios son públicos. Puedes leerlos, discutirlos y mejorarlos."],
  ["document_search", "Medido, no prometido", "Publicamos cómo medimos, y también lo que falta o no hemos podido probar."],
]

desktop_link = "El escritorio, pieza a pieza"
desktop_title = "Todo donde esperas encontrarlo"
desktop_text = "Merlon es el escritorio de MerlOS. El menú Inicio, la barra de tareas, los ajustes rápidos, las notificaciones y Configuración están como en Windows 11, así que hay poco que volver a aprender. Debajo está KDE Plasma, con todas sus opciones."
desktop_alt = "El menú Inicio abierto en el centro de la pantalla, sobre la barra de tareas"
desktop_points = [
  ["Un mismo aspecto en las aplicaciones", "Los mismos botones, menús y listas en las aplicaciones de KDE y Qt, en claro y en oscuro. Las de GTK conservan el suyo."],
  ["Un menú Inicio que busca", "Escribe y encuentra aplicaciones, ajustes y documentos. Lo que más usas, anclado."],
  ["Ajustes rápidos", "Wifi, Bluetooth, volumen, brillo, luz nocturna y modo oscuro, a un clic del reloj."],
  ["Lo que has copiado", "Un icono en la barra enseña el texto, las imágenes y los archivos del portapapeles, y los borra."],
  ["Carpetas para compartir", "Botón derecho sobre una carpeta, y eliges quién la abre desde los otros equipos de casa."],
  ["Fondos propios", "Cintas, arcos, mosaicos… diez diseños hechos para MerlOS, cada uno con su versión clara y su versión oscura."],
]

apps_title = "Aplicaciones hechas para este escritorio"
apps_text = "Seis aplicaciones con el mismo diseño, claras u oscuras como tu tema. También funcionan en otras distribuciones con Plasma 6."
code = "Ver el código"
apps_note = "Las imágenes de Seguridad son de un equipo de ejemplo con todas las protecciones activadas. Las del reproductor son de Sintel y Big Buck Bunny, © Blender Foundation, con licencia CC BY 3.0."

updates_title = "Una actualización que sale mal se deshace"
updates_text = "El sistema es una sola imagen y se cambia entera. La anterior se queda en el disco."
updates_steps = [
  ["Se construye", "Con la última base de Fedora y las aplicaciones Merlon."],
  ["Se prueba", "Se instala en una máquina virtual, se arranca y se usa. Si algo falla, no se publica."],
  ["Se firma", "Tu equipo solo acepta imágenes con la firma de MerlOS."],
  ["Reinicias", "Se descarga sola y se usa en el siguiente arranque. Si no te convence, vuelves atrás."],
]

giants_title = "A hombros de gigantes"
giants_text = "Casi todo lo que hace funcionar MerlOS lo han hecho otras personas, durante décadas, y lo han puesto al alcance de todos. Nosotros añadimos una capa encima. Gracias."
giants = [
  ["Fedora® Kinoite", "https://fedoraproject.org/atomic-desktops/kinoite/", "La base del sistema: sus paquetes, su seguridad y la forma de actualizarse como una imagen."],
  ["KDE Plasma", "https://kde.org/plasma-desktop/", "El escritorio al que Merlon da su aspecto, con sus ventanas, sus ajustes y muchas de sus aplicaciones."],
  ["GNU", "https://www.gnu.org/", "Las herramientas y bibliotecas que hay debajo, y la idea de que el software debe ser libre."],
  ["Linux", "https://www.kernel.org/", "El núcleo que habla con el equipo y sobre el que funciona todo lo demás."],
]
giants_design = "El diseño sigue el de Windows 11, de Microsoft: cuando alguien ya lo ha hecho bien, merece la pena aprender de ello. Sus iconos Fluent y su letra Selawik son libres; el logo, los fondos y lo demás son nuestros."
remix = "MerlOS es un Fedora Remix: contiene software de Fedora modificado y también software que no es de Fedora. El Proyecto Fedora no lo proporciona ni le da soporte."
remix_link = "Consigue el Fedora oficial, sin modificar, en fedoraproject.org"

status_title = "En qué punto estamos"
status_text = "Cada versión se construye y se prueba entera, pero sigue siendo un proyecto para quien disfruta probando cosas. Lo más nuevo ya está en el código, y saldrá en la próxima imagen."
done_title = "Funciona"
done = ["Escritorio, Configuración, Administrador de tareas y Seguridad", "Imágenes firmadas y probadas antes de publicarse", "Actualizaciones automáticas, con vuelta atrás", "En el código, para la próxima imagen: la Tienda, la Terminal, el asistente del primer arranque, las carpetas compartidas y el portapapeles en la barra"]
todo_title = "Falta"
todo = ["Publicar la imagen con todo eso", "Un instalador", "Probar la actualización desde la versión anterior", "Abrir las carpetas compartidas desde un Windows de verdad", "El reproductor dentro de la imagen", "Comparar el reproductor con gráficas de AMD e Intel"]
status_cta = "Constrúyelo tú, o ayuda"

footer = "Software libre con licencia GPL-3.0-or-later."
independent = "MerlOS es un proyecto independiente. Este sitio no está afiliado al Proyecto Fedora, Red Hat, KDE ni Microsoft, ni cuenta con su respaldo."
marks = "Fedora y Fedora Remix son marcas comerciales o registradas de Red Hat, Inc. o sus filiales en Estados Unidos y otros países. KDE es una marca registrada de KDE e.V. Linux es la marca registrada de Linus Torvalds. Windows es una marca del grupo de empresas Microsoft."
+++
