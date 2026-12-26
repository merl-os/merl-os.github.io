+++
title = "MerlOS"
[extra]
description = "Una distribución de Linux segura, inmutable y fácil de reconocer, hecha con mucha IA y a la vista de todos."
locale = "es_ES"
other_lang = "English"
other_path = "/"
nav = [["#vision", "La idea"], ["#protection", "Seguridad"], ["#apps", "Aplicaciones"], ["#updates", "Actualizaciones"], ["#status", "Estado"]]

headline = "Así debería ser el escritorio Linux"
lead = "Seguro por dentro y conocido por fuera. MerlOS es un sistema inmutable, con el aspecto de Windows 11 y tus aplicaciones bajo llave. Software libre y vibe coded."
cta = "Verlo en GitHub"
cta2 = "Qué falta todavía"
warning = "Está en una fase temprana: aún no tiene instalador y no está listo para un equipo del que dependas."
hero_alt = "El escritorio de MerlOS con Configuración, el Administrador de tareas y el Reproductor multimedia abiertos"

vision_title = "Una idea clara de cómo tendría que ser"
vision_text = "Linux tiene las mejores piezas de seguridad que existen, pero casi siempre sueltas y para quien sabe montarlas. MerlOS las junta en un escritorio que cualquiera reconoce."
vision_points = [
  ["shield_lock", "Seguro", "Varias capas de protección, y una sola aplicación que te dice cuáles están activas y qué falta."],
  ["taskbar", "Conocido", "Inicio, la barra de tareas y Configuración están donde los has visto siempre."],
  ["cube", "Difícil de romper", "El sistema no se modifica: se cambia entero. Si una actualización sale mal, vuelves a la anterior."],
]

protection_title = "La seguridad, por capas"
protection_text = "Si una falla, queda la siguiente. Unas vienen puestas y otras las eliges tú."
protection_groups = [
  { name = "Desde el primer arranque", layers = [
    ["cube", "Sistema inmutable", "Los archivos del sistema son de solo lectura mientras lo usas."],
    ["checkmark", "Imágenes firmadas", "Tu equipo solo acepta actualizaciones con la firma de MerlOS."],
    ["window_shield", "Cortafuegos y SELinux", "Lo que llega de fuera se filtra, y cada servicio se queda en su sitio."],
    ["laptop", "Núcleo reforzado", "Cierra puertas que un escritorio no necesita y que los ataques suelen usar."],
    ["pulse", "EDR siempre atento", "Vigila en vivo el robo de contraseñas, los programas ocultos y los que se cuelan en el inicio."],
  ] },
  { name = "Cuando tú quieras", layers = [
    ["lock_closed", "Bóvedas cifradas", "Los datos de cada aplicación, cifrados en su propia bóveda. Se cierra sola cuando dejas de usarla."],
    ["globe_shield", "DNS cifrado y con filtros", "Los anuncios, los rastreadores y los sitios peligrosos se bloquean antes de cargarse."],
    ["person_key", "VPN", "Todo el equipo por un túnel cifrado, con excepciones para las aplicaciones que elijas."],
    ["options", "Cortafuegos de salida", "Decide qué aplicación puede conectarse, y a dónde."],
    ["search_settings", "auditd y Tetragon", "El EDR baja hasta el núcleo: auditd deja constancia y Tetragon, con eBPF, puede cortar el ataque."],
  ] },
]
protection_note = "El DNS con filtros, la VPN, el cortafuegos de salida, auditd y Tetragon ya funcionan con Seguridad, pero aún no vienen preparados en la imagen: hoy hay que configurarlos una vez."

ai_title = "Vibe coded, y a mucha honra"
ai_text = "Usamos la IA a fondo: escribe la mayor parte de nuestro código. La idea, el criterio y las decisiones son nuestros. Es lo que permite a un proyecto pequeño aspirar a un escritorio entero."
ai_points = [
  ["shield_checkmark", "Se prueba antes de publicarse", "Cada imagen se instala, se arranca y se usa en una máquina virtual. Si algo falla, no sale."],
  ["code", "Todo a la vista", "El código, las pruebas y los cambios son públicos. Puedes leerlos, discutirlos y mejorarlos."],
  ["document_search", "Medido, no prometido", "Publicamos cómo medimos, y también lo que falta o no hemos podido probar."],
]

desktop_title = "Todo donde esperas encontrarlo"
desktop_text = "Merlon es el escritorio de MerlOS. El menú Inicio, la barra de tareas, los ajustes rápidos, las notificaciones y Configuración están como en Windows 11, así que hay poco que volver a aprender. Debajo está KDE Plasma, con todas sus opciones."
desktop_alt = "El menú Inicio abierto en el centro de la pantalla, sobre la barra de tareas"
desktop_points = [
  ["Un mismo aspecto en las aplicaciones", "Los mismos botones, menús y listas en las aplicaciones de KDE y Qt, en claro y en oscuro. Las de GTK conservan el suyo."],
  ["Un menú Inicio que busca", "Escribe y encuentra aplicaciones, ajustes y documentos. Lo que más usas, anclado."],
  ["Ajustes rápidos", "Wifi, Bluetooth, volumen, brillo, luz nocturna y modo oscuro, a un clic del reloj."],
]

apps_title = "Aplicaciones hechas para este escritorio"
apps_text = "Cuatro aplicaciones con el mismo diseño, claras u oscuras como tu tema. También funcionan en otras distribuciones con Plasma 6."
code = "Ver el código"
apps = [
  { id = "settings", name = "Configuración", title = "Todo tu equipo, en un solo sitio", text = "Todos los ajustes de Plasma, ordenados como en Windows 11. Dejas de buscar y encuentras.", repo = "merlon-control-panel", shot = "settings-home", alt = "La página de inicio de Configuración, con el nombre del equipo, la red y los ajustes más usados", rows = [
    ["settings-themes", "Cambia de aspecto de una vez", "Elige un tema y cambian las ventanas, los colores, los iconos y el fondo. Si quieres, el modo oscuro llega solo por la noche."],
    ["settings-taskbar", "La barra de tareas, a tu medida", "Más grande o más compacta, con los iconos juntos o separados. Y junto al reloj, solo lo que te interesa ver."],
  ], points = [
    ["search_settings", "Un buscador que te entiende", "Encuentra cada ajuste por su nombre de Windows o por el de Plasma."],
    ["arrow_sync", "Una página para actualizar", "El sistema, las aplicaciones y el firmware, juntos."],
    ["flash", "Sin botón de aceptar", "Casi todos los cambios se guardan al momento. Los demás te lo dicen."],
    ["laptop", "Solo lo que tienes", "Los ajustes de hardware que no está conectado no estorban."],
    ["grid", "No falta nada", "Están todos los ajustes de escritorio de Plasma, también los avanzados."],
    ["sparkle", "Cuidada por dentro", "Las mismas tarjetas e interruptores en cada página, no solo en la portada."],
  ] },
  { id = "taskmanager", name = "Administrador de tareas", title = "Descubre qué frena tu equipo", text = "Lo que gasta cada aplicación, de un vistazo. Pulsa Ctrl + Mayús + Esc y ahí está.", repo = "merlon-taskmanager", shot = "tasks-processes", alt = "La página Procesos, con el procesador, la memoria, el disco, la red y la gráfica que usa cada aplicación", rows = [
    ["tasks-cpu", "El último minuto, dibujado", "Procesador, memoria, discos y red, cada uno con su gráfica y sus datos. También la tarjeta gráfica, por ahora solo si es NVIDIA."],
    ["tasks-memory", "Adónde se va la memoria", "Cuánta está en uso, cuánta es caché y cuánta queda de verdad."],
  ], points = [
    ["startup", "Un inicio más ligero", "Mira cuánto le cuesta al equipo cada aplicación que se abre sola, y desactiva la que sobre."],
    ["efficiency", "Modo de eficiencia", "Frena la aplicación que gasta demasiado sin tener que cerrarla."],
    ["history", "Un mes de memoria", "El tiempo de procesador de cada aplicación en los últimos 30 días."],
    ["details", "Hasta el último detalle", "Cada proceso, con 28 columnas para elegir, su prioridad y sus núcleos."],
    ["services", "Servicios", "Inicia, detén o reinicia los del sistema y los tuyos."],
    ["pause", "Quieto un momento", "Mantén pulsada la tecla Ctrl y la lista deja de moverse."],
  ] },
  { id = "mediaplayer", name = "Reproductor multimedia", title = "El cine, tal como se hizo", text = "Te dice si la película llega a tu pantalla tal como es y, si no, por qué y cómo arreglarlo. Hecho sobre mpv.", note = "Aún no viene en la imagen de MerlOS: se instala aparte.", repo = "merlon-mpv", shot = "player-fidelity", alt = "Una película con el panel Fidelidad abierto, que explica qué la cambia", rows = [
    ["player-palette", "Todo a una tecla", "Pulsa Ctrl + K y escribe lo que quieres hacer. Encuentra cualquier acción y te enseña su atajo."],
    ["player-home", "Sigue donde lo dejaste", "Lo que estabas viendo y los vídeos de tus carpetas, con su imagen y listos para continuar."],
  ], points = [
    ["video", "HDR sin tocar", "En una pantalla HDR la película sale tal cual. En las demás se adapta escena a escena."],
    ["timer", "Cada fotograma, a su hora", "Y si alguno llega tarde, lo cuenta y te lo dice."],
    ["subtitles", "Subtítulos a tu gusto", "Se cargan solos. Elige su tamaño y su altura, corrige el retraso o pon dos a la vez."],
    ["play", "Mira antes de saltar", "Una imagen de cada momento al pasar por la barra."],
    ["keyboard", "Las teclas de MPC-HC", "Las de siempre, y todas se pueden cambiar."],
    ["folder_people", "Tus carpetas de red", "Abre películas de una carpeta compartida de Windows o por SSH."],
  ], credit = "Las imágenes son de Sintel y Big Buck Bunny, © Blender Foundation, con licencia CC BY 3.0." },
  { id = "security", name = "Seguridad", title = "Sabes si estás protegido", text = "Revisa el equipo entero, te explica cada punto con palabras normales y te dice cómo arreglarlo. Las bóvedas, la red y la vigilancia se manejan desde aquí.", note = "En las imágenes, un equipo de ejemplo con todas las protecciones activadas.", repo = "merlon-defender", shot = "security-home", alt = "La página de inicio de Seguridad: el equipo está protegido y todas las áreas están en verde", rows = [
    ["security-edr", "Un vigilante que explica lo que ve", "Avisa si un programa toca tus contraseñas, se ejecuta sin dejar rastro o se cuela en el inicio. Cada aviso dice qué ha pasado y qué puedes hacer."],
    ["security-vaults", "Tus aplicaciones, bajo llave", "Firefox, Signal o el correo guardan sus datos cifrados en una bóveda. Ves cuáles están abiertas y quién las usa, y se cierran solas cuando terminas."],
  ], points = [
    ["lock_closed", "Una contraseña para todas", "Cada bóveda tiene su propia clave de 256 bits. Tú solo recuerdas una."],
    ["window_shield", "Ábrelo aislado", "¿No te fías de un archivo? Botón derecho, y se abre sin red ni acceso a tus cosas."],
    ["pulse", "Quién habla con quién", "A qué sitios se conecta cada aplicación, y si lo hace por la VPN."],
    ["globe_shield", "Filtros a tu medida", "Siete proveedores de DNS y siete niveles de filtro, con una pausa cuando la necesites."],
    ["alert", "Avisa lo justo", "Un escudo junto al reloj cambia si algo necesita tu atención."],
    ["history", "Privacidad en lo pequeño", "Borra el portapapeles al rato y apaga el Bluetooth que no usas."],
  ] },
]

player_title = "Tu película, en un segundo"
player_text = "Esto tarda cada reproductor desde que lo abres hasta que la película se mueve, y lo que gasta mientras la ves. VLC arranca antes; en 4K, Merlon es el que menos memoria usa."
player_head = ["Reproductor", "Se mueve en", "Memoria", "Procesador"]
player_tables = [
  { name = "Película 4K HDR", rows = [
    ["VLC 3.0.24", "0,65 s", "1189 MiB", "77 %"],
    ["Merlon 0.1.0", "1,05 s", "326 MiB", "5,5 %"],
    ["Dragon 26.12", "1,32 s", "690 MiB", "14,5 %"],
    ["Haruna 1.9 ¹", "1,58 s", "562 MiB", "5 %"],
    ["mpv 0.41 ²", "1,61 s", "337 MiB", "3 %"],
    ["Showtime 50.1", "1,85 s", "657 MiB", "84 %"],
    ["mpv 0.41", "1,94 s", "1198 MiB", "59 %"],
    ["Celluloid 0.30", "2,05 s", "1596 MiB", "100 %"],
  ] },
  { name = "Película 1080p", rows = [
    ["VLC 3.0.24", "0,99 s", "389 MiB", "31 %"],
    ["Merlon 0.1.0", "1,02 s", "285 MiB", "4 %"],
    ["Dragon 26.12", "1,29 s", "471 MiB", "4 %"],
    ["Haruna 1.9 ¹", "1,53 s", "463 MiB", "4 %"],
    ["mpv 0.41 ²", "1,53 s", "277 MiB", "2 %"],
    ["mpv 0.41", "1,61 s", "405 MiB", "10 %"],
    ["Celluloid 0.30", "1,64 s", "611 MiB", "27 %"],
    ["Showtime 50.1", "1,72 s", "423 MiB", "29 %"],
  ] },
]
player_notes = [
  "Medido el 25 de diciembre de 2026 en un solo equipo: Ryzen 9 5900X, RTX 2080 Ti y Fedora 45, con los paquetes de Fedora. Es la mediana de cinco vueltas. El procesador, en % de un núcleo. Con otra gráfica el orden puede cambiar: falta probar con AMD e Intel.",
  "¹ Con el FFmpeg completo de RPM Fusion; con el que carga su paquete no abre estas películas.",
  "² Con la tarjeta gráfica activada (--hwdec=auto), que no viene de serie.",
]
player_link = "Cómo se ha medido, con todas las cifras"
player_url = "https://github.com/merl-os/merlon-mpv/blob/main/docs/comparison.md"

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
status_text = "Cada versión se construye y se prueba entera, pero sigue siendo un proyecto para quien disfruta probando cosas."
done_title = "Funciona"
done = ["Escritorio, Configuración, Administrador de tareas y Seguridad", "Imágenes firmadas y probadas antes de publicarse", "Actualizaciones automáticas, con vuelta atrás"]
todo_title = "Falta"
todo = ["Que el DNS con filtros, la VPN, el cortafuegos de salida, auditd y Tetragon vengan preparados", "Un instalador", "Probar la actualización desde la versión anterior", "El reproductor dentro de la imagen", "Comparar el reproductor con gráficas de AMD e Intel"]
status_cta = "Constrúyelo tú, o ayuda"

footer = "Software libre con licencia GPL-3.0-or-later."
independent = "MerlOS es un proyecto independiente. Este sitio no está afiliado al Proyecto Fedora, Red Hat, KDE ni Microsoft, ni cuenta con su respaldo."
marks = "Fedora y Fedora Remix son marcas comerciales o registradas de Red Hat, Inc. o sus filiales en Estados Unidos y otros países. KDE es una marca registrada de KDE e.V. Linux es la marca registrada de Linus Torvalds. Windows es una marca del grupo de empresas Microsoft."
+++
